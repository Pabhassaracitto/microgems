'use strict';

const assert = require('node:assert/strict');
const crypto = require('node:crypto');
const fs = require('node:fs');
const path = require('node:path');
const { chromium } = require('playwright');

// 16 ký tự đầu sha256 — đúng định dạng tool/media_manifest.py và web/sw.js.
function sha256_16(buffer) {
  return crypto.createHash('sha256').update(buffer).digest('hex').slice(0, 16);
}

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

  // WEB-003: manifest media phải có và hash phải đúng với byte thật trong build.
  const mediaManifestFile = path.join(buildRoot, 'media-manifest.json');
  assert.ok(fs.existsSync(mediaManifestFile),
    'thiếu media-manifest.json — chạy python3 tool/media_manifest.py build/web sau khi build');
  const mediaManifest = JSON.parse(fs.readFileSync(mediaManifestFile, 'utf8'));
  assert.deepEqual(Object.keys(mediaManifest).sort(), [...packPaths].sort(),
    'media-manifest.json không khớp tập MP3/WebP của build');
  for (const asset of packPaths) {
    assert.equal(mediaManifest[asset],
      sha256_16(fs.readFileSync(path.join(buildRoot, asset))),
      `sai hash trong media-manifest.json: ${asset}`);
  }
  await waitForServer();

  const launchOptions = { headless: true, args: ['--no-sandbox'] };
  if (process.env.CHROMIUM_EXECUTABLE_PATH) {
    launchOptions.executablePath = process.env.CHROMIUM_EXECUTABLE_PATH;
  }
  const browser = await chromium.launch(launchOptions);
  const context = await browser.newContext({ serviceWorkers: 'allow' });
  let page = await context.newPage();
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
      const cacheName = `microgems:${scope}:media:v1`;
      if (!(await caches.keys()).includes(cacheName)) {
        throw new Error(`media cache not found: ${cacheName}`);
      }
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
      const cacheName = `microgems:${scope}:media:v1`;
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

    // 5. WEB-003-MEDIA-CACHE: đổi build hash → SW mới kích hoạt →
    //    offline mọi file media vẫn 200 MÀ KHÔNG tải lại (0 request mạng).
    const scopePrefix = await page.evaluate(() =>
      `microgems:${new URL('./', document.baseURI).href}:`);
    const mediaCacheName = `${scopePrefix}media:v1`;
    const beforeUpdate = await page.evaluate(async ({ prefix, media }) => {
      const names = await caches.keys();
      return {
        names,
        shell: names.filter((name) => name.startsWith(prefix) && name !== media),
        mediaPresent: names.includes(media),
      };
    }, { prefix: scopePrefix, media: mediaCacheName });
    assert.ok(beforeUpdate.mediaPresent, 'media cache chưa tồn tại sau khi tải gói');
    assert.ok(beforeUpdate.shell.length >= 1, 'chưa thấy cache shell của build hiện tại');

    fs.appendFileSync(path.join(buildRoot, 'flutter_bootstrap.js'),
      '\n/* WEB-003-MEDIA-CACHE: e2e giả lập bản build mới */\n');
    const newBuildHash = crypto.createHash('sha256')
      .update(fs.readFileSync(path.join(buildRoot, 'flutter_bootstrap.js')))
      .digest('hex');
    await page.reload({ waitUntil: 'domcontentloaded', timeout: 60000 });
    await page.waitForFunction(async () => {
      const registration = await navigator.serviceWorker.getRegistration();
      return Boolean(registration && registration.waiting);
    }, null, { timeout: 60000 });

    // Tab cũ còn mở thì SW mới chờ; đóng hết trang thì nó tự kích hoạt.
    let updated = false;
    for (let attempt = 0; attempt < 10 && !updated; attempt += 1) {
      await page.close();
      await new Promise((resolve) => setTimeout(resolve, 300));
      page = await context.newPage();
      page.setDefaultTimeout(60000);
      page.on('pageerror', (error) => pageErrors.push(error.message));
      await page.goto(appUrl.href, { waitUntil: 'domcontentloaded', timeout: 60000 });
      updated = await page.evaluate((build) => {
        const controller = navigator.serviceWorker.controller;
        return Boolean(controller && controller.scriptURL.includes(`build=${build}`));
      }, newBuildHash);
    }
    assert.ok(updated, 'SW build mới không kích hoạt sau khi đóng tab cũ');

    const afterUpdate = await page.evaluate(async ({ shell, media }) => {
      const names = await caches.keys();
      return {
        shellGone: shell.every((name) => !names.includes(name)),
        mediaPresent: names.includes(media),
        names,
      };
    }, { shell: beforeUpdate.shell, media: mediaCacheName });
    assert.ok(afterUpdate.shellGone,
      `cache shell build cũ chưa bị dọn: ${afterUpdate.names.join(', ')}`);
    assert.ok(afterUpdate.mediaPresent, 'cache media bị xoá khi SW mới kích hoạt');

    await admin('/__e2e__/stats/reset');
    await context.setOffline(true);
    const swUpdateReload = await page.reload({ waitUntil: 'domcontentloaded', timeout: 60000 });
    assert.equal(swUpdateReload && swUpdateReload.status(), 200,
      'reload offline sau khi cập nhật SW thất bại');
    await page.waitForFunction(() => Boolean(
      document.querySelector('flutter-view, flt-glass-pane, canvas')),
    null, { timeout: 45000 });
    const survivedOffline = await page.evaluate(async (assets) => {
      const check = async (list) => Promise.all(list.map(async (asset) => {
        try {
          const response = await fetch(asset);
          return { asset, status: response.status };
        } catch (error) {
          return { asset, status: 0, error: String(error) };
        }
      }));
      const status = JSON.parse(await window.microgemsStarterPackStatus());
      return { audio: await check(assets.mp3), images: await check(assets.webp), status };
    }, { mp3: audioPaths, webp: imagePaths });
    const failedAfterUpdate = [
      ...survivedOffline.audio.filter((item) => item.status !== 200),
      ...survivedOffline.images.filter((item) => item.status !== 200),
    ];
    assert.deepEqual(failedAfterUpdate, [],
      `file media offline sau cập nhật SW: ${JSON.stringify(failedAfterUpdate.slice(0, 5))}`);
    assert.equal(survivedOffline.status.done, packPaths.length,
      'status sau cập nhật SW không khớp số file đã cache');
    assert.equal(survivedOffline.status.total, packPaths.length);
    await context.setOffline(false);
    const survivedStats = await admin('/__e2e__/stats');
    const survivedRequestCount = Object.values(survivedStats.mediaRequests)
      .reduce((sum, count) => sum + count, 0);
    assert.equal(survivedRequestCount, 0,
      `media bị tải lại sau cập nhật SW: ${JSON.stringify(survivedStats.mediaRequests)}`);

    // 6. WEB-003: đổi nội dung 1 mp3 (manifest khác hash) → chỉ file đó tải lại.
    const changedAsset = audioPaths[0];
    fs.appendFileSync(path.join(buildRoot, changedAsset), Buffer.from('WEB-003'));
    const mediaManifestPath = path.join(buildRoot, 'media-manifest.json');
    const diskManifest = JSON.parse(fs.readFileSync(mediaManifestPath, 'utf8'));
    diskManifest[changedAsset] = sha256_16(fs.readFileSync(path.join(buildRoot, changedAsset)));
    fs.writeFileSync(mediaManifestPath, `${JSON.stringify(diskManifest, null, 1)}\n`);
    await admin('/__e2e__/stats/reset');
    const changedResult = JSON.parse(await page.evaluate(() => window.microgemsStarterPackStart()));
    assert.equal(changedResult.done, packPaths.length, 'gói phải đủ file sau khi đổi 1 mp3');
    assert.equal(changedResult.total, packPaths.length);
    const changedStats = await admin('/__e2e__/stats');
    assert.deepEqual(changedStats.mediaRequests, { [`/microgems/${changedAsset}`]: 1 },
      `chỉ file đổi nội dung được tải lại: ${JSON.stringify(changedStats.mediaRequests)}`);

    // 7. WEB-003: file xoá khỏi manifest thì mất khỏi cache media, không tải lại gì.
    const removedAsset = audioPaths[1];
    const manifestAfterChange = JSON.parse(fs.readFileSync(mediaManifestPath, 'utf8'));
    delete manifestAfterChange[removedAsset];
    fs.writeFileSync(mediaManifestPath, `${JSON.stringify(manifestAfterChange, null, 1)}\n`);
    await admin('/__e2e__/stats/reset');
    const removedResult = JSON.parse(await page.evaluate(() => window.microgemsStarterPackStart()));
    assert.equal(removedResult.total, packPaths.length - 1,
      'total phải trừ file đã xoá khỏi manifest');
    assert.equal(removedResult.done, packPaths.length - 1);
    const removedStillCached = await page.evaluate(async (asset) => {
      const scope = new URL('./', document.baseURI).href;
      const cache = await caches.open(`microgems:${scope}:media:v1`);
      return Boolean(await cache.match(new URL(asset, document.baseURI).href));
    }, removedAsset);
    assert.equal(removedStillCached, false,
      `file ${removedAsset} đã xoá khỏi manifest nhưng vẫn còn trong cache media`);
    const removedStats = await admin('/__e2e__/stats');
    assert.deepEqual(removedStats.mediaRequests, {},
      `không được tải lại file nào: ${JSON.stringify(removedStats.mediaRequests)}`);

    assert.deepEqual(pageErrors, [], `Flutter page errors: ${pageErrors.join('; ')}`);
    const report = [
      `${audioPaths.length} MP3 + ${imagePaths.length} WebP cached (${(finalState.bytes / 1000000).toFixed(3)} MB)`,
      `first download ${firstDownloadMs} ms; resume ${resumeDownloadMs} ms`,
      `offline reload: index 200, ${offlineResult.audio.length} MP3 + ${offlineResult.images.length} WebP status 200, Range 206`,
      `interruption preserved ${partialState.done}/${partialState.total}; resume fetched only ${resumeFetchCount} missing media files`,
    ].join(' · ');
    console.log(`::notice title=WEB-002-STARTER-PACK::${report}`);
    console.log(`WEB-002-STARTER-PACK: ${report}`);
    const mediaReport = [
      `cập nhật build hash: cache media còn ${packPaths.length} file, offline 200, 0 request mạng`,
      `đổi 1 mp3: chỉ ${Object.keys(changedStats.mediaRequests).length} file được tải lại`,
      `xoá 1 file khỏi manifest: cache còn ${removedResult.done} file, không tải lại gì`,
    ].join(' · ');
    console.log(`::notice title=WEB-003-MEDIA-CACHE::${mediaReport}`);
    console.log(`WEB-003-MEDIA-CACHE: ${mediaReport}`);
    if (process.env.GITHUB_STEP_SUMMARY) {
      fs.appendFileSync(process.env.GITHUB_STEP_SUMMARY,
        `\n## WEB-002-STARTER-PACK · Chromium offline\n\n- ${report}\n` +
        `\n## WEB-003-MEDIA-CACHE · Chromium\n\n- ${mediaReport}\n`);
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
