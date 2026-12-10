'use strict';

const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { chromium } = require('playwright');

const appUrl = new URL(process.env.WEB_E2E_BASE_URL || 'http://127.0.0.1:4173/microgems/');
if (!appUrl.pathname.endsWith('/')) appUrl.pathname += '/';
const origin = appUrl.origin;
const buildRoot = path.resolve(process.env.WEB_BUILD_DIR || 'build/web');

function walkFiles(directory) {
  if (!fs.existsSync(directory)) return [];
  return fs.readdirSync(directory, { withFileTypes: true }).flatMap((entry) => {
    const fullPath = path.join(directory, entry.name);
    return entry.isDirectory() ? walkFiles(fullPath) : [fullPath];
  });
}

function builtAssets(directory, extension) {
  return walkFiles(directory)
    .filter((file) => path.extname(file).toLowerCase() === extension)
    .map((file) => path.relative(buildRoot, file).split(path.sep).join('/'))
    .sort();
}

async function waitForServer() {
  const health = new URL('/__e2e__/health', origin);
  for (let attempt = 0; attempt < 40; attempt += 1) {
    try {
      const response = await fetch(health);
      if (response.ok) return;
    } catch (_) {
      // Server is still starting.
    }
    await new Promise((resolve) => setTimeout(resolve, 250));
  }
  throw new Error(`E2E server did not start: ${health}`);
}

async function admin(pathname) {
  const response = await fetch(new URL(pathname, origin));
  assert.equal(response.status, 200, `E2E server endpoint ${pathname}`);
  return response.json();
}

async function run() {
  const audioPaths = builtAssets(path.join(buildRoot, 'assets', 'assets', 'audio'), '.mp3');
  const imagePaths = builtAssets(path.join(buildRoot, 'assets', 'assets', 'bits'), '.webp');
  const packPaths = [...audioPaths, ...imagePaths];
  assert.ok(audioPaths.length > 0, 'Flutter build contains no MP3 assets');
  assert.ok(fs.existsSync(path.join(buildRoot, 'assets', 'AssetManifest.bin.json')),
    'Flutter AssetManifest.bin.json is missing');
  await waitForServer();

  const launchOptions = { headless: true, args: ['--no-sandbox'] };
  if (process.env.CHROMIUM_EXECUTABLE_PATH) {
    launchOptions.executablePath = process.env.CHROMIUM_EXECUTABLE_PATH;
  }
  const browser = await chromium.launch(launchOptions);
  const context = await browser.newContext({ serviceWorkers: 'allow' });
  const page = await context.newPage();
  page.setDefaultTimeout(60000);
  const pageErrors = [];
  page.on('pageerror', (error) => pageErrors.push(error.message));

  let firstDownloadMs;
  let resumeDownloadMs;
  let finalState;
  let partialState;
  let resumeFetchCount;
  let offlineResult;

  try {
    const response = await page.goto(appUrl.href, { waitUntil: 'domcontentloaded' });
    assert.equal(response && response.status(), 200, 'app shell did not load online');
    await page.waitForFunction(async () => {
      if (typeof window.microgemsStarterPackStart !== 'function') return false;
      const registration = await navigator.serviceWorker.getRegistration();
      return Boolean(registration && registration.active &&
        registration.active.state === 'activated');
    }, null, { timeout: 120000 });

    // 1–2. Service Worker active; tải gói đầy đủ và đối chiếu manifest với build.
    const startedAt = Date.now();
    const fullResult = await page.evaluate(async () => window.microgemsStarterPackStart());
    firstDownloadMs = Date.now() - startedAt;
    finalState = JSON.parse(fullResult);
    assert.equal(finalState.done, packPaths.length, 'starter pack did not cache every media file');
    assert.equal(finalState.total, packPaths.length,
      `manifest count (${finalState.total}) differs from built MP3/WebP count (${packPaths.length})`);
    assert.equal(audioPaths.length, 203, 'expected the 203 starter-pack MP3 files in this build');

    // 3. Offline reload, index JSON + every MP3 return 200; cached Range is synthesized as 206.
    await context.setOffline(true);
    const offlineReload = await page.reload({ waitUntil: 'domcontentloaded', timeout: 60000 });
    assert.equal(offlineReload && offlineReload.status(), 200, 'app did not reload from shell cache offline');
    await page.waitForFunction(() => Boolean(
      document.querySelector('flutter-view, flt-glass-pane, canvas')),
    null, { timeout: 45000 });
    offlineResult = await page.evaluate(async (assets) => {
      const index = await fetch('assets/assets/data/index.json');
      const audio = await Promise.all(assets.mp3.map(async (asset) => {
        try {
          const response = await fetch(asset);
          return { asset, status: response.status };
        } catch (error) {
          return { asset, status: 0, error: String(error) };
        }
      }));
      const images = await Promise.all(assets.webp.map(async (asset) => {
        try {
          const response = await fetch(asset);
          return { asset, status: response.status };
        } catch (error) {
          return { asset, status: 0, error: String(error) };
        }
      }));
      const range = await fetch(assets.mp3[0], { headers: { Range: 'bytes=0-31' } });
      const rangeBytes = await range.arrayBuffer();
      return {
        indexStatus: index.status,
        audio,
        images,
        rangeStatus: range.status,
        rangeHeader: range.headers.get('Content-Range'),
        rangeLength: rangeBytes.byteLength,
      };
    }, { mp3: audioPaths, webp: imagePaths });
    assert.equal(offlineResult.indexStatus, 200, 'index.json was not available offline');
    assert.equal(offlineResult.audio.length, audioPaths.length);
    const failedAudio = offlineResult.audio.filter((item) => item.status !== 200);
    assert.deepEqual(failedAudio, [], `MP3 fetches failed offline: ${JSON.stringify(failedAudio.slice(0, 5))}`);
    const failedImages = offlineResult.images.filter((item) => item.status !== 200);
    assert.deepEqual(failedImages, [], `WebP fetches failed offline: ${JSON.stringify(failedImages.slice(0, 5))}`);
    assert.equal(offlineResult.rangeStatus, 206, 'offline Range request did not return 206');
    assert.match(offlineResult.rangeHeader || '', /^bytes 0-31\//);
    assert.equal(offlineResult.rangeLength, 32);

    // 4. Xóa riêng media khỏi cache, làm chậm tải, cắt mạng giữa chừng rồi resume.
    await context.setOffline(false);
    await page.evaluate(async (assets) => {
      const scope = new URL('./', document.baseURI).href;
      const prefix = `microgems:${scope}:`;
      const cacheName = (await caches.keys()).find((name) => name.startsWith(prefix));
      if (!cacheName) throw new Error('starter-pack cache not found');
      const cache = await caches.open(cacheName);
      await Promise.all(assets.map((asset) => cache.delete(new URL(asset, document.baseURI).href)));
    }, packPaths);

    const seedProgress = await admin('/__e2e__/stats/reset');
    assert.equal(seedProgress.reset, true);
    await admin('/__e2e__/delay?ms=500');
    await page.evaluate(() => {
      window.__e2eStarterPackResult = null;
      window.__e2eStarterPackError = null;
      window.microgemsStarterPackStart().then(
        (result) => { window.__e2eStarterPackResult = result; },
        (error) => { window.__e2eStarterPackError = String(error); },
      );
    });
    await page.waitForFunction(() => {
      const state = window.__microgemsStarterPackProgress;
      return state && state.status === 'starter-pack-progress' && state.done >= 3;
    }, null, { timeout: 30000 });
    await context.setOffline(true);
    await page.waitForFunction(() => Boolean(window.__e2eStarterPackError), null, { timeout: 30000 });
    await context.setOffline(false);
    await admin('/__e2e__/delay?ms=0');

    const partialJson = await page.evaluate(async () => window.microgemsStarterPackStatus());
    partialState = JSON.parse(partialJson);
    assert.ok(partialState.done > 0, 'mid-download interruption did not preserve completed files');
    assert.ok(partialState.done < partialState.total, 'interruption occurred after the entire pack finished');
    const alreadyCachedPaths = await page.evaluate(async (assets) => {
      const scope = new URL('./', document.baseURI).href;
      const prefix = `microgems:${scope}:`;
      const cacheName = (await caches.keys()).find((name) => name.startsWith(prefix));
      const cache = await caches.open(cacheName);
      const cached = [];
      for (const asset of assets) {
        if (await cache.match(new URL(asset, document.baseURI).href)) cached.push(asset);
      }
      return cached;
    }, packPaths);
    assert.equal(alreadyCachedPaths.length, partialState.done,
      'status count does not match complete cache entries after interruption');

    // Reset network counters; a resumed pass must request only missing files.
    await admin('/__e2e__/stats/reset');
    const missingPaths = packPaths.filter((asset) => !alreadyCachedPaths.includes(asset));
    const resumeStartedAt = Date.now();
    const resumedJson = await page.evaluate(async () => window.microgemsStarterPackStart());
    resumeDownloadMs = Date.now() - resumeStartedAt;
    const resumed = JSON.parse(resumedJson);
    assert.equal(resumed.done, packPaths.length);
    assert.equal(resumed.total, packPaths.length);
    const stats = await admin('/__e2e__/stats');
    const mediaStats = stats.mediaRequests;
    for (const asset of packPaths) {
      const requestPath = `/microgems/${asset}`;
      const expected = missingPaths.includes(asset) ? 1 : 0;
      assert.equal(mediaStats[requestPath] || 0, expected,
        `${requestPath} requested ${mediaStats[requestPath] || 0} time(s), expected ${expected}`);
    }
    resumeFetchCount = Object.values(mediaStats).reduce((sum, count) => sum + count, 0);
    assert.equal(resumeFetchCount, missingPaths.length,
      'resume fetched an unexpected number of missing media files');

    assert.deepEqual(pageErrors, [], `Flutter page errors: ${pageErrors.join('; ')}`);
    const report = [
      `${audioPaths.length} MP3 + ${imagePaths.length} WebP cached (${(finalState.bytes / 1000000).toFixed(3)} MB)`,
      `first download ${firstDownloadMs} ms; resume ${resumeDownloadMs} ms`,
      `offline reload: index 200, ${offlineResult.audio.length} MP3 + ${offlineResult.images.length} WebP status 200, Range 206`,
      `interruption preserved ${partialState.done}/${partialState.total}; resume fetched only ${resumeFetchCount} missing media files`,
    ].join(' · ');
    console.log(`::notice title=WEB-002-STARTER-PACK::${report}`);
    console.log(`WEB-002-STARTER-PACK: ${report}`);
    if (process.env.GITHUB_STEP_SUMMARY) {
      fs.appendFileSync(process.env.GITHUB_STEP_SUMMARY,
        `\n## WEB-002-STARTER-PACK · Chromium offline\n\n- ${report}\n`);
    }
  } finally {
    await context.close();
    await browser.close();
    await admin('/__e2e__/delay?ms=0').catch(() => {});
  }
}

run().catch((error) => {
  console.error('WEB-002-STARTER-PACK Chromium E2E failed:', error);
  const detail = String(error && error.stack ? error.stack : error)
    .replace(/%/g, '%25')
    .replace(/\r/g, '%0D')
    .replace(/\n/g, '%0A');
  console.log(`::error title=WEB-002-STARTER-PACK E2E::${detail}`);
  process.exitCode = 1;
});
