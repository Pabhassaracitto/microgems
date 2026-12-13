'use strict';

// WEB-004-WEBKIT-FIREFOX: một bộ kiểm offline, chạy trên Chromium, WebKit và Firefox.
//
// Cùng một kịch bản, cùng một thứ tự cho cả ba engine. Chỗ nào engine xử sự khác
// thì bộ kiểm ĐO hành vi đó trước, rồi chọn một trong hai cách, không bao giờ bỏ
// qua im lặng:
//   - 🟡 LIMIT: ném `EngineLimitation` kèm lý do + số đo, báo `::warning` trong CI,
//     ghi nguyên nhân vào bảng kết quả của PR và vào Step Summary;
//   - đổi sang một phép kiểm tất định đúng cho mọi engine: `context.setOffline()`
//     không cắt được fetch của Service Worker (cả 3 engine đều "treo" hoặc lỗi sau
//     vài giây), nên "mất mạng giữa chừng" chỉ còn là QUAN SÁT (ghi lại phản ứng
//     của từng engine), còn "resume chỉ tải file thiếu" được kiểm bằng cách xoá
//     đúng một tập con khỏi cache rồi tải lại — không phụ thuộc hành vi offline.
// Mỗi bước còn có trần thời gian riêng để treo lộ ra trong vài phút.

const assert = require('node:assert/strict');
const crypto = require('node:crypto');
const fs = require('node:fs');
const path = require('node:path');

const ENGINE_LABELS = {
  chromium: 'Chromium',
  webkit: 'WebKit (gần Safari)',
  firefox: 'Firefox',
};

const STATUS_ICONS = { PASS: '✅', LIMIT: '🟡', FAIL: '❌', SKIP: '⏭️' };

// Trần thời gian từng bước: treo phải lộ ra trong vài phút, không đợi hết
// timeout 45 phút của job. Bước nào vượt trần thì ghi rõ tên bước.
const STEP_TIMEOUT_MS = {
  'manifest-integrity': 60000,
  'service-worker-ready': 180000,
  'starter-pack-download': 300000,
  'storage-persist': 60000,
  'storage-estimate': 60000,
  'offline-reload': 120000,
  'offline-assets': 180000,
  'offline-range-206': 60000,
  'interrupt-keeps-files': 240000,
  'resume-only-missing': 120000,
  'sw-update-media-cache': 300000,
  'changed-media-refetch': 180000,
  'removed-media-pruned': 180000,
  'no-page-errors': 30000,
};

function withTimeout(promise, milliseconds, label) {
  let timer;
  const timeout = new Promise((resolve, reject) => {
    timer = setTimeout(() => reject(new Error(
      `bước "${label}" vượt trần ${Math.round(milliseconds / 1000)} s — coi như treo`)),
    milliseconds);
  });
  return Promise.race([promise, timeout]).finally(() => clearTimeout(timer));
}

// 16 ký tự đầu sha256 — đúng định dạng tool/media_manifest.py và web/sw.js.
function sha256_16(buffer) {
  return crypto.createHash('sha256').update(buffer).digest('hex').slice(0, 16);
}

function walkFiles(directory) {
  if (!fs.existsSync(directory)) return [];
  return fs.readdirSync(directory, { withFileTypes: true }).flatMap((entry) => {
    const fullPath = path.join(directory, entry.name);
    return entry.isDirectory() ? walkFiles(fullPath) : [fullPath];
  });
}

function builtAssets(buildRoot, directory, extension) {
  return walkFiles(directory)
    .filter((file) => path.extname(file).toLowerCase() === extension)
    .map((file) => path.relative(buildRoot, file).split(path.sep).join('/'))
    .sort();
}

// Giới hạn engine CHỈ được ném khi đã quan sát thấy, kèm bằng chứng đo được.
// Không dùng nó để che lỗi ứng dụng: mỗi chỗ ném là một phép đo cụ thể trong bước đó.
class EngineLimitation extends Error {
  constructor(checkId, reason, evidence) {
    super(`giới hạn engine ở "${checkId}": ${reason}`);
    this.name = 'EngineLimitation';
    this.checkId = checkId;
    this.reason = reason;
    this.evidence = evidence;
  }
}

async function waitForServer(origin) {
  const health = new URL('/__e2e__/health', origin);
  for (let attempt = 0; attempt < 40; attempt += 1) {
    try {
      const response = await fetch(health);
      if (response.ok) return;
    } catch (_) {
      // Server còn đang khởi động.
    }
    await new Promise((resolve) => setTimeout(resolve, 250));
  }
  throw new Error(`E2E server did not start: ${health}`);
}

function megabytes(bytes) {
  return `${(Number(bytes || 0) / 1000000).toFixed(3)} MB`;
}

function createSession({ engine, browser, context, appUrl, buildRoot }) {
  const audioPaths = builtAssets(buildRoot,
    path.join(buildRoot, 'assets', 'assets', 'audio'), '.mp3');
  const imagePaths = builtAssets(buildRoot,
    path.join(buildRoot, 'assets', 'assets', 'bits'), '.webp');
  const session = {
    engine,
    engineLabel: ENGINE_LABELS[engine] || engine,
    browser,
    context,
    appUrl,
    buildRoot,
    origin: appUrl.origin,
    audioPaths,
    imagePaths,
    packPaths: [...audioPaths, ...imagePaths],
    page: null,
    currentStep: null,
    pageSeq: 0,
    pageErrors: [],
    teardownErrors: [],
    consoleErrors: [],
    failedRequests: [],
    httpErrors: [],
    offline: false,
    measurements: {},
    storage: {},
  };

  session.admin = async (pathname) => {
    const response = await fetch(new URL(pathname, session.origin));
    assert.equal(response.status, 200, `E2E server endpoint ${pathname}`);
    return response.json();
  };

  session.newPage = async () => {
    const page = await context.newPage();
    page.setDefaultTimeout(60000);
    // Ghi lỗi kèm bước đang chạy: hỏng ở đâu phải chỉ đúng bước, không gộp cả phiên.
    page.__id = ++session.pageSeq;
    page.__closeRequestedAt = null;
    page.on('pageerror', (error) => {
      const record = {
        step: session.currentStep,
        pageId: page.__id,
        pageClosed: page.isClosed(),
        message: error.message,
        stack: String(error.stack || '').split('\n').slice(0, 4).join(' | '),
        url: page.url(),
      };
      // Tab do chính bộ kiểm đóng giữa lúc đang tải (để SW mới kích hoạt) sẽ
      // huỷ request đang bay → engine báo lỗi trong loader. Đó là tác dụng phụ
      // của cách kiểm, không phải lỗi app: ghi riêng, vẫn hiện trong báo cáo.
      const closing = page.__closeRequestedAt !== null &&
        Date.now() - page.__closeRequestedAt < 10000;
      if (record.pageClosed || closing) {
        session.teardownErrors.push(record);
      } else {
        session.pageErrors.push(record);
      }
    });
    page.on('console', (message) => {
      if (message.type() !== 'error') return;
      const location = message.location();
      session.consoleErrors.push({
        step: session.currentStep,
        text: message.text(),
        url: location && location.url ? location.url : null,
      });
    });
    page.on('response', (response) => {
      if (response.status() < 400) return;
      session.httpErrors.push({
        step: session.currentStep,
        url: response.url(),
        status: response.status(),
      });
    });
    page.on('requestfailed', (request) => {
      const failure = request.failure();
      session.failedRequests.push({
        step: session.currentStep,
        url: request.url(),
        error: failure ? failure.errorText : 'unknown',
      });
    });
    session.page = page;
    return page;
  };

  // Đóng tab do bộ kiểm chủ động: đánh dấu thời điểm để lỗi phát sinh do huỷ
  // request đang bay được xếp vào teardown, không tính là lỗi app.
  session.closePage = async (page) => {
    page.__closeRequestedAt = Date.now();
    await page.close();
  };

  session.goOffline = async () => {
    await context.setOffline(true);
    session.offline = true;
  };

  session.goOnline = async () => {
    await context.setOffline(false);
    session.offline = false;
  };

  return session;
}

// Đo `navigator.storage.estimate()` và dung lượng cache thật của origin.
// Không assert: đây là số liệu để so sánh engine, ghi vào bảng trong PR.
async function measureStorage(session) {
  return session.page.evaluate(async () => {
    const result = {
      estimateSupported: Boolean(navigator.storage && navigator.storage.estimate),
      usage: null,
      quota: null,
      persisted: null,
      caches: {},
      cacheEntries: 0,
      cacheBytes: 0,
      error: null,
    };
    try {
      if (result.estimateSupported) {
        const estimate = await navigator.storage.estimate();
        result.usage = typeof estimate.usage === 'number' ? estimate.usage : null;
        result.quota = typeof estimate.quota === 'number' ? estimate.quota : null;
        result.details = estimate.usageDetails || null;
      }
      if (navigator.storage && typeof navigator.storage.persisted === 'function') {
        result.persisted = await navigator.storage.persisted();
      }
    } catch (error) {
      result.error = String(error && error.message ? error.message : error);
    }
    try {
      for (const name of await caches.keys()) {
        const cache = await caches.open(name);
        let entries = 0;
        let bytes = 0;
        for (const request of await cache.keys()) {
          const response = await cache.match(request);
          if (!response) continue;
          entries += 1;
          const contentLength = Number(response.headers.get('Content-Length'));
          if (Number.isFinite(contentLength) && contentLength > 0) {
            bytes += contentLength;
          } else if (response.status === 200) {
            bytes += (await response.clone().arrayBuffer()).byteLength;
          }
        }
        result.caches[name] = { entries, bytes };
        result.cacheEntries += entries;
        result.cacheBytes += bytes;
      }
    } catch (error) {
      result.cacheError = String(error && error.message ? error.message : error);
    }
    return result;
  });
}

function createSteps() {
  return [
    {
      id: 'manifest-integrity',
      title: 'Build đủ MP3/WebP, media-manifest.json khớp hash từng file',
      async run(session) {
        const { audioPaths, imagePaths, packPaths, buildRoot } = session;
        assert.ok(audioPaths.length > 0, 'Flutter build contains no MP3 assets');
        assert.equal(audioPaths.length, 203,
          'expected the 203 starter-pack MP3 files in this build');
        assert.ok(imagePaths.length > 0, 'Flutter build contains no WebP assets');
        assert.ok(fs.existsSync(path.join(buildRoot, 'assets', 'AssetManifest.bin.json')),
          'Flutter AssetManifest.bin.json is missing');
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
        session.mediaManifestFile = mediaManifestFile;
        return `${audioPaths.length} MP3 + ${imagePaths.length} WebP, hash khớp`;
      },
    },
    {
      id: 'service-worker-ready',
      title: 'Trang tải online, Service Worker cài và kích hoạt',
      async run(session) {
        const page = await session.newPage();
        const response = await page.goto(session.appUrl.href, { waitUntil: 'domcontentloaded' });
        assert.equal(response && response.status(), 200, 'app shell did not load online');
        await page.waitForFunction(async () => {
          if (typeof window.microgemsStarterPackStart !== 'function') return false;
          const registration = await navigator.serviceWorker.getRegistration();
          return Boolean(registration && registration.active &&
            registration.active.state === 'activated');
        }, null, { timeout: 120000 });
        return 'SW active';
      },
    },
    {
      id: 'storage-persist',
      title: 'navigator.storage.persist() trả lời trong 5 s',
      async run(session) {
        // Firefox từng treo vô hạn ở đây, làm cả gói 49 Bit không bao giờ tải.
        // Đo và ghi lại, không chặn: app đã tự đặt trần 3 s cho lời hứa này.
        const result = await session.page.evaluate(async () => {
          if (!navigator.storage || typeof navigator.storage.persist !== 'function') {
            return { supported: false };
          }
          const startedAt = Date.now();
          const outcome = await Promise.race([
            navigator.storage.persist().then((value) => ({ resolved: value })),
            new Promise((resolve) => setTimeout(() => resolve({ hung: true }), 5000)),
          ]);
          return { supported: true, elapsedMs: Date.now() - startedAt, ...outcome };
        });
        session.measurements.persist = result;
        if (!result.supported) return 'engine không có navigator.storage.persist()';
        if (result.hung) return 'KHÔNG trả lời trong 5 s (app có trần 3 s nên vẫn tải gói được)';
        return `trả lời ${result.resolved} sau ${result.elapsedMs} ms`;
      },
    },
    {
      id: 'starter-pack-download',
      title: 'Tải gói 49 Bit: cache đủ MP3 + WebP theo manifest',
      async run(session) {
        const startedAt = Date.now();
        const fullResult = await session.page.evaluate(
          async () => window.microgemsStarterPackStart());
        session.measurements.firstDownloadMs = Date.now() - startedAt;
        const finalState = JSON.parse(fullResult);
        session.measurements.packState = finalState;
        assert.equal(finalState.done, session.packPaths.length,
          'starter pack did not cache every media file');
        assert.equal(finalState.total, session.packPaths.length,
          `manifest count (${finalState.total}) differs from built MP3/WebP count (${session.packPaths.length})`);
        return `${finalState.done}/${finalState.total} file · ${megabytes(finalState.bytes)} · ${session.measurements.firstDownloadMs} ms`;
      },
    },
    {
      id: 'storage-estimate',
      title: 'Đo navigator.storage.estimate() và dung lượng cache sau khi tải gói',
      async run(session) {
        const storage = await measureStorage(session);
        session.storage.afterPack = storage;
        const parts = [];
        if (!storage.estimateSupported) {
          parts.push('engine không có navigator.storage.estimate()');
        } else {
          parts.push(`usage ${megabytes(storage.usage)}`);
          parts.push(`quota ${megabytes(storage.quota)}`);
        }
        parts.push(`cache ${megabytes(storage.cacheBytes)} / ${storage.cacheEntries} entry`);
        if (storage.persisted !== null) parts.push(`persisted=${storage.persisted}`);
        if (storage.error) parts.push(`estimate lỗi: ${storage.error}`);
        if (storage.cacheError) parts.push(`đọc cache lỗi: ${storage.cacheError}`);
        return parts.join(' · ');
      },
    },
    {
      id: 'offline-reload',
      title: 'Offline: tải lại trang từ cache shell vẫn 200 và app dựng hình',
      async run(session) {
        await session.goOffline();
        const offlineReload = await session.page.reload(
          { waitUntil: 'domcontentloaded', timeout: 60000 });
        assert.equal(offlineReload && offlineReload.status(), 200,
          'app did not reload from shell cache offline');
        await session.page.waitForFunction(() => Boolean(
          document.querySelector('flutter-view, flt-glass-pane, canvas')),
        null, { timeout: 45000 });
        return 'reload 200 + app dựng hình';
      },
    },
    {
      id: 'offline-assets',
      title: 'Offline: index.json và mọi MP3/WebP trả 200',
      async run(session) {
        const result = await session.page.evaluate(async (assets) => {
          const check = async (list) => Promise.all(list.map(async (asset) => {
            try {
              const response = await fetch(asset);
              return { asset, status: response.status };
            } catch (error) {
              return { asset, status: 0, error: String(error) };
            }
          }));
          const index = await fetch('assets/assets/data/index.json');
          return {
            indexStatus: index.status,
            audio: await check(assets.mp3),
            images: await check(assets.webp),
          };
        }, { mp3: session.audioPaths, webp: session.imagePaths });
        session.measurements.offlineAssets = result;
        assert.equal(result.indexStatus, 200, 'index.json was not available offline');
        assert.equal(result.audio.length, session.audioPaths.length);
        const failedAudio = result.audio.filter((item) => item.status !== 200);
        assert.deepEqual(failedAudio, [],
          `MP3 fetches failed offline: ${JSON.stringify(failedAudio.slice(0, 5))}`);
        const failedImages = result.images.filter((item) => item.status !== 200);
        assert.deepEqual(failedImages, [],
          `WebP fetches failed offline: ${JSON.stringify(failedImages.slice(0, 5))}`);
        return `index 200 · ${result.audio.length} MP3 + ${result.images.length} WebP đều 200`;
      },
    },
    {
      id: 'offline-range-206',
      title: 'Offline: Range request được Service Worker trả 206 đúng 32 byte',
      async run(session) {
        const result = await session.page.evaluate(async (asset) => {
          const range = await fetch(asset, { headers: { Range: 'bytes=0-31' } });
          const rangeBytes = await range.arrayBuffer();
          return {
            rangeStatus: range.status,
            rangeHeader: range.headers.get('Content-Range'),
            rangeLength: rangeBytes.byteLength,
          };
        }, session.audioPaths[0]);
        session.measurements.offlineRange = result;
        assert.equal(result.rangeStatus, 206, 'offline Range request did not return 206');
        assert.match(result.rangeHeader || '', /^bytes 0-31\//);
        assert.equal(result.rangeLength, 32);
        return `206 · ${result.rangeHeader} · ${result.rangeLength} byte`;
      },
    },
    {
      id: 'interrupt-keeps-files',
      title: 'Cắt mạng giữa chừng: file đã tải vẫn còn, có mạng lại thì gói đủ',
      async run(session) {
        const page = session.page;
        const { packPaths } = session;
        await session.goOnline();
        await page.evaluate(async (assets) => {
          const scope = new URL('./', document.baseURI).href;
          const cacheName = `microgems:${scope}:media:v1`;
          if (!(await caches.keys()).includes(cacheName)) {
            throw new Error(`media cache not found: ${cacheName}`);
          }
          const cache = await caches.open(cacheName);
          await Promise.all(assets.map((asset) => cache.delete(new URL(asset, document.baseURI).href)));
        }, packPaths);

        const seedProgress = await session.admin('/__e2e__/stats/reset');
        assert.equal(seedProgress.reset, true);
        await session.admin('/__e2e__/delay?ms=500');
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

        await session.goOffline();
        // Đo phản ứng của engine khi mất mạng giữa chừng, thay vì giả định:
        //  - 'lỗi'  : fetch của Service Worker bị huỷ, gói dừng và báo lỗi;
        //  - 'treo' : fetch đứng im, tự chạy tiếp khi có mạng lại;
        //  - 'xong' : offline không tới được Service Worker (gói vẫn tải hết).
        let outcome = 'treo';
        const interruptDeadline = Date.now() + 25000;
        let interrupted = null;
        while (Date.now() < interruptDeadline) {
          interrupted = await page.evaluate(() => ({
            error: window.__e2eStarterPackError,
            status: window.__microgemsStarterPackProgress &&
              window.__microgemsStarterPackProgress.status,
            done: (window.__microgemsStarterPackProgress &&
              window.__microgemsStarterPackProgress.done) || 0,
            total: (window.__microgemsStarterPackProgress &&
              window.__microgemsStarterPackProgress.total) || 0,
          }));
          if (interrupted.error) { outcome = 'lỗi'; break; }
          if (interrupted.status === 'starter-pack-complete') { outcome = 'xong'; break; }
          await new Promise((resolve) => setTimeout(resolve, 500));
        }
        session.measurements.interruptOutcome = outcome;

        const partialState = JSON.parse(
          await page.evaluate(async () => window.microgemsStarterPackStatus()));
        session.measurements.partialState = partialState;

        if (outcome === 'xong') {
          throw new EngineLimitation('interrupt-keeps-files',
            'context.setOffline() không cắt được fetch của Service Worker, nên không tạo được tình huống mất mạng giữa chừng',
            `gói vẫn chạy tới ${interrupted.done}/${interrupted.total} dù trình duyệt đang offline`);
        }

        // Cắt mạng xong: file đã tải phải còn nguyên (đọc cache, không cần mạng).
        assert.ok(partialState.done > 0,
          'cắt mạng giữa chừng làm mất cả những file đã tải xong');
        assert.ok(partialState.done < partialState.total,
          'cắt mạng sau khi gói đã tải xong, không đo được phần dở dang');

        await session.goOnline();
        await session.admin('/__e2e__/delay?ms=0');
        // Fetch treo có thể tự chạy tiếp ngay khi có mạng: chờ SW ổn định trước
        // khi gọi tải tiếp, để hai vòng tải không chồng nhau.
        if (outcome === 'treo') {
          let settleDone = -1;
          let settleSince = Date.now();
          const settleDeadline = Date.now() + 60000;
          while (Date.now() < settleDeadline) {
            const done = await page.evaluate(async () =>
              JSON.parse(await window.microgemsStarterPackStatus()).done);
            if (done !== settleDone) {
              settleDone = done;
              settleSince = Date.now();
            } else if (Date.now() - settleSince > 2000) {
              break;
            }
            await new Promise((resolve) => setTimeout(resolve, 500));
          }
        }

        // Người dùng bấm tải tiếp: gói phải đủ file, không mất file đã có.
        const completed = JSON.parse(
          await page.evaluate(async () => window.microgemsStarterPackStart()));
        session.measurements.afterReconnect = completed;
        assert.equal(completed.done, packPaths.length,
          `sau khi có mạng lại, gói phải đủ file (${completed.done}/${completed.total})`);
        assert.equal(completed.total, packPaths.length);
        return `cắt mạng: ${outcome} · giữ ${partialState.done}/${partialState.total} file · có mạng lại: ${completed.done}/${completed.total}`;
      },
      // Nếu offline thực sự không tới được Service Worker thì gói đã tải xong;
      // khôi phục để các bước sau còn kiểm được.
      async recover(session) {
        await session.goOnline();
        await session.admin('/__e2e__/delay?ms=0');
        const state = JSON.parse(await session.page.evaluate(
          async () => window.microgemsStarterPackStart()));
        return `${state.done}/${state.total} file`;
      },
    },
    {
      id: 'resume-only-missing',
      title: 'Resume chỉ tải file còn thiếu, không tải lại file đã có',
      async run(session) {
        const page = session.page;
        const { packPaths } = session;
        await session.goOnline();
        // Xoá đúng 1/7 số file khỏi cache media = mô phỏng gói tải dở tất định,
        // không phụ thuộc việc engine có cắt được mạng của Service Worker hay không.
        const subset = packPaths.filter((asset, index) => index % 7 === 0);
        await page.evaluate(async (assets) => {
          const scope = new URL('./', document.baseURI).href;
          const cache = await caches.open(`microgems:${scope}:media:v1`);
          await Promise.all(assets.map((asset) =>
            cache.delete(new URL(asset, document.baseURI).href)));
        }, subset);
        await session.admin('/__e2e__/stats/reset');
        const startedAt = Date.now();
        const resumed = JSON.parse(
          await page.evaluate(async () => window.microgemsStarterPackStart()));
        session.measurements.resumeDownloadMs = Date.now() - startedAt;
        assert.equal(resumed.done, packPaths.length, 'gói chưa đủ file sau khi resume');
        assert.equal(resumed.total, packPaths.length);
        const mediaStats = (await session.admin('/__e2e__/stats')).mediaRequests;
        const expected = subset.map((asset) => `/microgems/${asset}`).sort();
        assert.deepEqual(Object.keys(mediaStats).sort(), expected,
          `resume tải ${Object.keys(mediaStats).length} file, phải đúng ${subset.length} file đã xoá: ` +
          JSON.stringify(mediaStats));
        assert.ok(Object.values(mediaStats).every((count) => count === 1),
          `mỗi file thiếu chỉ được tải đúng 1 lần: ${JSON.stringify(mediaStats)}`);
        session.measurements.resumeFetchCount = Object.keys(mediaStats).length;
        session.measurements.missingAtResume = subset.length;
        return `xoá ${subset.length} file khỏi cache → resume tải đúng ${Object.keys(mediaStats).length} file · ${session.measurements.resumeDownloadMs} ms`;
      },
    },
    {
      id: 'sw-update-media-cache',
      title: 'Bản build mới kích hoạt SW mới: cache media bền sống, offline vẫn 200, 0 request mạng',
      async run(session) {
        const page = session.page;
        const { packPaths, buildRoot } = session;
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
        session.measurements.shellCachesBefore = beforeUpdate.shell;

        fs.appendFileSync(path.join(buildRoot, 'flutter_bootstrap.js'),
          '\n/* WEB-003-MEDIA-CACHE: e2e giả lập bản build mới */\n');
        const newBuildHash = crypto.createHash('sha256')
          .update(fs.readFileSync(path.join(buildRoot, 'flutter_bootstrap.js')))
          .digest('hex');
        await page.reload({ waitUntil: 'domcontentloaded', timeout: 60000 });

        // WEB-005-WEBKIT-SW-FLAKE: nguyên nhân gốc của ca chập chờn.
        //
        // Cách cũ đóng tab rồi MỞ TAB MỚI TRONG SCOPE rồi ngủ 300–500 ms để
        // "chờ" SW mới. Hai lỗi cùng lúc:
        //  1. NGỦ THAY VÌ CHỜ: `page.close()` trả về không có nghĩa engine đã
        //     làm xong việc kích hoạt; đọc `navigator.serviceWorker.controller`
        //     sau một khoảng ngủ cố định là đua với trình duyệt.
        //  2. ĐÓNG TAB QUÁ SỚM: đo trên CI (20 lần/chế độ) cho thấy khi tab
        //     đăng ký bị đóng LÚC worker mới đang `installing`, WebKit treo
        //     bước cài đó vĩnh viễn (`installing` mãi, `controllerchange` = 0,
        //     controller vẫn là bản cũ) — cùng dạng lỗi Playwright WebKit đã
        //     ghi nhận ("install stuck in installing when the page that
        //     registered it navigates away during the install"). Đó chính là
        //     ca đỏ chập chờn: cùng một mã, lần thì bản mới kịp `waiting` trước
        //     khi đóng tab, lần thì không.
        // Cách sửa, mỗi bước chờ đúng một SỰ KIỆN/TRẠNG THÁI, không ngủ mò:
        //  a. Chờ bản mới cài xong (`waiting`) TRƯỚC khi đóng tab — đóng lúc
        //     `installing` là tự tay làm treo bước cài (điều 2 ở trên).
        //  b. Đóng tab, mở MỘT tab trong scope: lần điều hướng này là thứ làm
        //     bản mới kích hoạt (cả 3 engine chỉ kích hoạt ở lần điều hướng kế
        //     tiếp, không phải lúc tab cuối đóng).
        //  c. Chờ `registration.active` mang hash mới VÀ `controller` của tab
        //     cũng là bản mới (client do bản mới điều khiển).
        //  d. Chờ `activate` dọn xong cache shell build cũ rồi mới kiểm offline.
        // Không nới lỏng điều kiện nào: bản mới vẫn phải thật kích hoạt, cache
        // shell cũ vẫn phải bị dọn, cache media vẫn phải sống.
        const waitForState = async (targetPage, description, probe, timeoutMs = 90000) => {
          const deadline = Date.now() + timeoutMs;
          let last = null;
          while (Date.now() < deadline) {
            last = await targetPage.evaluate(probe.source, probe.args || null);
            if (probe.done(last)) return last;
            // Nhịp hỏi ngắn: mỗi vòng là một câu hỏi ngắn hạn, không phải một
            // promise treo trong trang (promise treo từng làm WebKit bỏ nhịp).
            await new Promise((resolve) => setTimeout(resolve, 250));
          }
          assert.fail(`${description} — trạng thái cuối: ${JSON.stringify(last)}`);
        };

        // a. Bản mới phải cài xong (waiting) trước khi đóng tab đăng ký nó.
        const waitingState = await waitForState(page, 'SW build mới không vào trạng thái waiting', {
          source: async ({ marker }) => {
            const registration = await navigator.serviceWorker.getRegistration();
            const worker = registration && (registration.waiting || registration.installing);
            return {
              waiting: Boolean(registration && registration.waiting),
              installing: Boolean(registration && registration.installing),
              state: worker ? worker.state : null,
              scriptURL: worker ? worker.scriptURL : null,
              active: registration && registration.active ? registration.active.scriptURL : null,
              marker,
            };
          },
          args: { marker: newBuildHash },
          done: (state) => state.waiting ||
            Boolean(state.active && state.active.includes(`build=${newBuildHash}`)),
        });
        session.measurements.newWorkerWaiting = waitingState;

        // b. Đóng tab trong scope (không còn client nào trong scope), rồi mở
        // trang quan sát rỗng NGOÀI scope để thao tác trên registration mà
        // không tự tạo client mới chặn bản mới kích hoạt.
        await session.closePage(page);
        const observer = await session.context.newPage();
        observer.setDefaultTimeout(60000);
        const scope = new URL('./', session.appUrl).href;
        let updateState;
        try {
          await observer.goto(new URL('/__e2e__/blank', session.origin).href,
            { waitUntil: 'domcontentloaded', timeout: 60000 });

          // c. Kích hoạt tường minh bản đang chờ — vẫn là kích hoạt THẬT của
          // Service Worker, không phải nới lỏng: sau đó vẫn phải kiểm
          // registration.active, controller của tab và việc dọn cache shell cũ.
          // Vì sao cần: theo spec, bản đang `waiting` chỉ kích hoạt khi KHÔNG
          // còn client nào do bản cũ điều khiển. Nếu bước (a) mất nhiều thời
          // gian cài (WebKit chậm lần chạy đó) thì lần điều hướng "để kích
          // hoạt" lại thành client của bản cũ và bản mới đứng `waiting` tiếp —
          // đó là dạng chập chờn thứ hai đo được trên CI.
          const activation = await observer.evaluate(async ({ marker, scope }) => {
            const registration = await navigator.serviceWorker.getRegistration(scope);
            const pending = registration && (registration.waiting || registration.installing);
            if (!pending) return { posted: false, reason: 'không có worker chờ' };
            if (pending.state === 'installing') {
              await new Promise((resolve) => {
                const timer = setTimeout(resolve, 90000);
                pending.addEventListener('statechange', () => {
                  if (pending.state !== 'installing') {
                    clearTimeout(timer);
                    resolve();
                  }
                });
              });
            }
            const target = registration.waiting;
            if (!target) return { posted: false, reason: `state=${pending.state}` };
            target.postMessage({ type: 'WEB-005:skip-waiting' });
            return { posted: true, scriptURL: target.scriptURL, marker };
          }, { marker: newBuildHash, scope });
          session.measurements.swActivation = activation;

          // d. Chờ bản mới nắm quyền: `activation.active` đúng hash.
          updateState = await waitForState(observer,
            'SW build mới không kích hoạt sau khi đóng tab cũ', {
              source: async ({ scope }) => {
                const registration = await navigator.serviceWorker.getRegistration(scope);
                return {
                  active: registration && registration.active
                    ? registration.active.scriptURL : null,
                  waiting: registration && registration.waiting
                    ? registration.waiting.scriptURL : null,
                  installing: registration && registration.installing
                    ? registration.installing.scriptURL : null,
                };
              },
              args: { marker: newBuildHash, scope },
              done: (state) => Boolean(state.active && state.active.includes(`build=${newBuildHash}`)),
            });

          // e. `activate` (dọn cache shell cũ) phải chạy xong trước khi kiểm
          // offline: nếu không, request của trang bị huỷ giữa lúc dọn (WebKit xoá
          // Cache Storage chậm hơn Chromium) → lỗi trang giả ở bước sau.
          const cleanupState = await waitForState(observer,
            'cache shell build cũ chưa bị dọn sau khi SW mới kích hoạt', {
              source: async ({ shell }) => {
                const names = await caches.keys();
                return { names, remaining: shell.filter((name) => names.includes(name)) };
              },
              args: { shell: beforeUpdate.shell },
              done: (state) => state.remaining.length === 0,
            });
          session.measurements.shellCleanup = cleanupState;
        } finally {
          await observer.close().catch(() => {});
        }
        session.measurements.swUpdate = updateState;

        // f. Mở tab trong scope: bản mới đã active nên tab này phải do nó điều
        // khiển, và phải tải được app shell.
        const activePage = await session.newPage();
        const reloaded = await activePage.goto(session.appUrl.href,
          { waitUntil: 'domcontentloaded', timeout: 60000 });
        assert.equal(reloaded && reloaded.status(), 200,
          'app shell không tải được sau khi SW mới kích hoạt');
        const tabState = await waitForState(activePage,
          'tab mở sau cập nhật không do SW build mới điều khiển', {
            source: async () => {
              const controller = navigator.serviceWorker.controller;
              return { controller: controller ? controller.scriptURL : null };
            },
            args: { marker: newBuildHash },
            done: (state) => Boolean(state.controller && state.controller.includes(`build=${newBuildHash}`)),
          });
        session.measurements.tabController = tabState;

        // Flutter còn đang boot (nạp canvaskit/`main.dart.js`) thì cắt mạng ngay
        // sẽ huỷ request đang bay → "Load failed"/"NS_BINDING_ABORTED" giả, đặc
        // biệt trên WebKit/Firefox. Chờ trang dựng hình xong (điều kiện của
        // chính các bước dưới) trước khi sang phần offline.
        await activePage.waitForFunction(() => Boolean(
          document.querySelector('flutter-view, flt-glass-pane, canvas')),
        null, { timeout: 45000 });

        const afterUpdate = await activePage.evaluate(async ({ shell, media }) => {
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

        await session.admin('/__e2e__/stats/reset');
        await session.goOffline();
        const swUpdateReload = await activePage.reload(
          { waitUntil: 'domcontentloaded', timeout: 60000 });
        assert.equal(swUpdateReload && swUpdateReload.status(), 200,
          'reload offline sau khi cập nhật SW thất bại');
        await activePage.waitForFunction(() => Boolean(
          document.querySelector('flutter-view, flt-glass-pane, canvas')),
        null, { timeout: 45000 });
        // Sau khi SW mới kích hoạt, mọi file shell phải còn trả được offline.
        // Đây là chỗ WebKit hay lộ lỗi nhất (module script của Flutter).
        const shellOffline = await activePage.evaluate(async (paths) => {
          const result = [];
          for (const file of paths) {
            try {
              const response = await fetch(file);
              result.push({ file, status: response.status });
            } catch (error) {
              result.push({ file, status: 0, error: String(error) });
            }
          }
          const controller = navigator.serviceWorker.controller;
          return { files: result, controller: controller ? controller.scriptURL : null };
        }, [
          'main.dart.js', 'flutter.js', 'flutter_bootstrap.js',
          'canvaskit/canvaskit.js', 'canvaskit/canvaskit.wasm',
          'assets/AssetManifest.bin.json', 'assets/assets/data/index.json',
        ]);
        session.measurements.shellOffline = shellOffline;
        const brokenShell = shellOffline.files.filter((item) => item.status !== 200);
        assert.deepEqual(brokenShell, [],
          `file shell không trả được offline sau cập nhật SW (controller: ${shellOffline.controller}): ` +
          JSON.stringify(brokenShell));

        const survivedOffline = await activePage.evaluate(async (assets) => {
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
        }, { mp3: session.audioPaths, webp: session.imagePaths });
        const failedAfterUpdate = [
          ...survivedOffline.audio.filter((item) => item.status !== 200),
          ...survivedOffline.images.filter((item) => item.status !== 200),
        ];
        assert.deepEqual(failedAfterUpdate, [],
          `file media offline sau cập nhật SW: ${JSON.stringify(failedAfterUpdate.slice(0, 5))}`);
        assert.equal(survivedOffline.status.done, packPaths.length,
          'status sau cập nhật SW không khớp số file đã cache');
        assert.equal(survivedOffline.status.total, packPaths.length);
        await session.goOnline();
        const survivedStats = await session.admin('/__e2e__/stats');
        const survivedRequestCount = Object.values(survivedStats.mediaRequests)
          .reduce((sum, count) => sum + count, 0);
        assert.equal(survivedRequestCount, 0,
          `media bị tải lại sau cập nhật SW: ${JSON.stringify(survivedStats.mediaRequests)}`);
        session.measurements.updateOfflineDone = survivedOffline.status.done;

        const storage = await measureStorage(session);
        session.storage.afterUpdate = storage;
        return `SW mới cài xong → kích hoạt, cache shell cũ đã dọn · ` +
          `tab do bản mới điều khiển · ` +
          `${packPaths.length} file offline 200 · 0 request mạng · cache ${megabytes(storage.cacheBytes)}`;
      },
    },
    {
      id: 'changed-media-refetch',
      title: 'Đổi nội dung 1 MP3: chỉ file đó được tải lại',
      async run(session) {
        const { audioPaths, packPaths, buildRoot } = session;
        const changedAsset = audioPaths[0];
        const mediaManifestPath = path.join(buildRoot, 'media-manifest.json');
        fs.appendFileSync(path.join(buildRoot, changedAsset), Buffer.from('WEB-003'));
        const diskManifest = JSON.parse(fs.readFileSync(mediaManifestPath, 'utf8'));
        diskManifest[changedAsset] = sha256_16(fs.readFileSync(path.join(buildRoot, changedAsset)));
        fs.writeFileSync(mediaManifestPath, `${JSON.stringify(diskManifest, null, 1)}\n`);
        await session.admin('/__e2e__/stats/reset');
        const changedResult = JSON.parse(await session.page.evaluate(
          () => window.microgemsStarterPackStart()));
        assert.equal(changedResult.done, packPaths.length,
          'gói phải đủ file sau khi đổi 1 mp3');
        assert.equal(changedResult.total, packPaths.length);
        const changedStats = await session.admin('/__e2e__/stats');
        assert.deepEqual(changedStats.mediaRequests, { [`/microgems/${changedAsset}`]: 1 },
          `chỉ file đổi nội dung được tải lại: ${JSON.stringify(changedStats.mediaRequests)}`);
        return `1 file tải lại (${path.basename(changedAsset)})`;
      },
    },
    {
      id: 'removed-media-pruned',
      title: 'Xoá 1 file khỏi manifest: mất khỏi cache media, không tải lại gì',
      async run(session) {
        const { audioPaths, packPaths, buildRoot } = session;
        const removedAsset = audioPaths[1];
        const mediaManifestPath = path.join(buildRoot, 'media-manifest.json');
        const manifestAfterChange = JSON.parse(fs.readFileSync(mediaManifestPath, 'utf8'));
        delete manifestAfterChange[removedAsset];
        fs.writeFileSync(mediaManifestPath, `${JSON.stringify(manifestAfterChange, null, 1)}\n`);
        await session.admin('/__e2e__/stats/reset');
        const removedResult = JSON.parse(await session.page.evaluate(
          () => window.microgemsStarterPackStart()));
        assert.equal(removedResult.total, packPaths.length - 1,
          'total phải trừ file đã xoá khỏi manifest');
        assert.equal(removedResult.done, packPaths.length - 1);
        const removedStillCached = await session.page.evaluate(async (asset) => {
          const scope = new URL('./', document.baseURI).href;
          const cache = await caches.open(`microgems:${scope}:media:v1`);
          return Boolean(await cache.match(new URL(asset, document.baseURI).href));
        }, removedAsset);
        assert.equal(removedStillCached, false,
          `file ${removedAsset} đã xoá khỏi manifest nhưng vẫn còn trong cache media`);
        const removedStats = await session.admin('/__e2e__/stats');
        assert.deepEqual(removedStats.mediaRequests, {},
          `không được tải lại file nào: ${JSON.stringify(removedStats.mediaRequests)}`);
        return `cache còn ${removedResult.done} file · 0 request mạng`;
      },
    },
    {
      id: 'no-page-errors',
      title: 'Không có page error nào trong suốt phiên kiểm',
      async run(session) {
        const describe = session.pageErrors.map((error) =>
          `[${error.step || 'không rõ bước'}] ${error.message}${error.url ? ` @ ${error.url}` : ''}` +
          `${error.stack ? ` (${error.stack})` : ''}`);
        const failedRequests = session.failedRequests.map((item) =>
          `[${item.step || '?'}] ${item.url} (${item.error})`);
        const httpErrors = session.httpErrors.map((item) =>
          `[${item.step || '?'}] HTTP ${item.status} ${item.url}`);
        const consoleErrors = session.consoleErrors.map((item) =>
          `[${item.step || '?'}] ${item.text}${item.url ? ` @ ${item.url}` : ''}`);
        const diagnostics = [
          failedRequests.length ? `request failed (${failedRequests.length}): ${failedRequests.slice(0, 8).join(' ; ')}` : null,
          httpErrors.length ? `HTTP lỗi (${httpErrors.length}): ${httpErrors.slice(0, 8).join(' ; ')}` : null,
          consoleErrors.length ? `console.error (${consoleErrors.length}): ${consoleErrors.slice(0, 8).join(' ; ')}` : null,
        ].filter(Boolean).join(' || ');
        assert.deepEqual(session.pageErrors, [],
          `Flutter page errors: ${describe.join('; ')}${diagnostics ? ` || ${diagnostics}` : ''}`);
        return 'không có lỗi trang';
      },
    },
  ];
}

async function runOfflineChecks({ engine, browser, context, appUrl, buildRoot }) {
  const session = createSession({ engine, browser, context, appUrl, buildRoot });
  await waitForServer(session.origin);

  const steps = createSteps();
  const results = [];
  let aborted = false;
  const startedAt = Date.now();

  for (const step of steps) {
    if (aborted) {
      results.push({
        id: step.id,
        title: step.title,
        status: 'SKIP',
        detail: 'bỏ vì bước trước hỏng',
      });
      continue;
    }
    const stepStartedAt = Date.now();
    session.currentStep = step.id;
    try {
      const timeoutMs = STEP_TIMEOUT_MS[step.id] || 120000;
      const detail = await withTimeout(step.run(session), timeoutMs, step.id);
      results.push({
        id: step.id,
        title: step.title,
        status: 'PASS',
        detail,
        ms: Date.now() - stepStartedAt,
      });
    } catch (error) {
      if (error instanceof EngineLimitation) {
        results.push({
          id: step.id,
          title: step.title,
          status: 'LIMIT',
          detail: error.reason,
          evidence: error.evidence,
          ms: Date.now() - stepStartedAt,
        });
        if (step.recover) {
          try {
            const recovered = await step.recover(session);
            results.push({
              id: `${step.id}-recover`,
              title: 'Khôi phục trạng thái để kiểm tiếp các bước sau',
              status: 'PASS',
              detail: recovered,
            });
          } catch (recoverError) {
            results.push({
              id: `${step.id}-recover`,
              title: 'Khôi phục trạng thái để kiểm tiếp các bước sau',
              status: 'FAIL',
              detail: String(recoverError && recoverError.message ? recoverError.message : recoverError),
            });
            aborted = true;
          }
        }
      } else {
        results.push({
          id: step.id,
          title: step.title,
          status: 'FAIL',
          detail: String(error && error.message ? error.message : error),
          stack: error && error.stack ? String(error.stack) : null,
          ms: Date.now() - stepStartedAt,
        });
        aborted = true;
        await session.goOnline().catch(() => {});
        await session.admin('/__e2e__/delay?ms=0').catch(() => {});
      }
    }
  }

  const durationMs = Date.now() - startedAt;
  const summary = summarize(results);
  report({ session, results, summary, durationMs });
  return { session, results, summary, durationMs };
}

function summarize(results) {
  const counts = { PASS: 0, LIMIT: 0, FAIL: 0, SKIP: 0 };
  for (const result of results) counts[result.status] = (counts[result.status] || 0) + 1;
  return { ...counts, total: results.length, ok: counts.FAIL === 0 };
}

function report({ session, results, summary, durationMs }) {
  const label = session.engineLabel;
  const storage = session.storage.afterPack || session.storage.afterUpdate || null;
  const storageText = storage
    ? [
      storage.estimateSupported
        ? `usage ${megabytes(storage.usage)} / quota ${megabytes(storage.quota)}`
        : 'không có navigator.storage.estimate()',
      `cache ${megabytes(storage.cacheBytes)} (${storage.cacheEntries} entry)`,
      storage.persisted !== null ? `persisted=${storage.persisted}` : null,
    ].filter(Boolean).join(' · ')
    : 'chưa đo được';

  const lines = [];
  lines.push(`WEB-004 ${label}: ${summary.PASS} đạt · ${summary.LIMIT} giới hạn engine · ${summary.FAIL} hỏng · ${summary.SKIP} bỏ (${(durationMs / 1000).toFixed(1)} s)`);
  for (const result of results) {
    lines.push(`  ${STATUS_ICONS[result.status] || '•'} ${result.id}: ${result.detail || ''}`);
  }
  lines.push(`  storage: ${storageText}`);
  const consoleErrors = session.consoleErrors || [];
  const failedRequests = session.failedRequests || [];
  if (consoleErrors.length) {
    lines.push(`  console.error (${consoleErrors.length}): ` +
      consoleErrors.slice(0, 5).map((item) =>
        `[${item.step || '?'}] ${item.text}${item.url ? ` @ ${item.url}` : ''}`).join(' ; '));
  }
  const teardownErrors = session.teardownErrors || [];
  if (teardownErrors.length) {
    lines.push(`  lỗi khi tự đóng tab (không tính là hỏng app, ${teardownErrors.length}): ` +
      teardownErrors.slice(0, 5).map((item) =>
        `[${item.step || '?'}#${item.pageId}] ${item.message}`).join(' ; '));
  }
  const httpErrors = session.httpErrors || [];
  if (httpErrors.length) {
    lines.push(`  HTTP lỗi (${httpErrors.length}): ` +
      httpErrors.slice(0, 5).map((item) =>
        `[${item.step || '?'}] ${item.status} ${item.url}`).join(' ; '));
  }
  if (failedRequests.length) {
    lines.push(`  request failed (${failedRequests.length}): ` +
      failedRequests.slice(0, 5).map((item) =>
        `[${item.step || '?'}] ${item.url} (${item.error})`).join(' ; '));
  }
  console.log(lines.join('\n'));

  const measurements = session.measurements || {};
  const persist = measurements.persist || {};
  const measureText = [
    `gói ${megabytes(measurements.packState && measurements.packState.bytes)}`,
    `tải lần đầu ${measurements.firstDownloadMs || 0} ms`,
    `resume ${measurements.resumeDownloadMs || 0} ms`,
    `cắt mạng: ${measurements.interruptOutcome || 'n/a'}`,
    `resume xin ${measurements.resumeFetchCount ?? 'n/a'}/${measurements.missingAtResume ?? 'n/a'} file`,
    `storage.persist: ${persist.supported === false ? 'không có API'
      : persist.hung ? 'KHÔNG trả lời trong 5 s' : `trả lời ${persist.resolved} sau ${persist.elapsedMs} ms`}`,
    `SW mới: ${measurements.swUpdate
      ? `waiting trước khi đóng tab=${Boolean(measurements.newWorkerWaiting.waiting)}, `
        + `kích hoạt=${(measurements.swUpdate.active || '').includes('build=')}, `
        + `tab do bản mới điều khiển=${Boolean(measurements.tabController.controller)}, `
        + `cache shell cũ còn ${measurements.shellCleanup.remaining.length}`
      : 'n/a'}`,
  ].join(' · ');
  console.log(`::notice title=WEB-004 ${label} số đo::${measureText}`);

  const annotation = `${summary.PASS}/${summary.total} đạt · ${summary.LIMIT} giới hạn engine · ${summary.FAIL} hỏng · storage: ${storageText}`;
  if (summary.ok) {
    console.log(`::notice title=WEB-004 ${label}::${annotation}`);
  } else {
    const failed = results.filter((result) => result.status === 'FAIL');
    const detail = failed.map((result) => `${result.id}: ${result.detail}`).join(' | ')
      .replace(/%/g, '%25').replace(/\r/g, '%0D').replace(/\n/g, '%0A');
    console.log(`::error title=WEB-004 ${label} hỏng::${detail}`);
  }
  for (const result of results.filter((item) => item.status === 'LIMIT')) {
    const detail = `check "${result.id}": ${result.detail}. Bằng chứng: ${result.evidence || 'xem log'}.`
      .replace(/%/g, '%25').replace(/\r/g, '%0D').replace(/\n/g, '%0A');
    console.log(`::warning title=WEB-004 ${label} giới hạn engine::${detail}`);
  }
  for (const result of results.filter((item) => item.status === 'FAIL' && item.stack)) {
    const detail = result.stack.replace(/%/g, '%25').replace(/\r/g, '%0D').replace(/\n/g, '%0A');
    console.log(`::error title=WEB-004 ${label} ${result.id}::${detail.slice(0, 60000)}`);
  }

  if (process.env.GITHUB_STEP_SUMMARY) {
    const rows = results.map((result) =>
      `| ${STATUS_ICONS[result.status] || '•'} \`${result.id}\` | ${result.title} | ${escapeCell(result.detail || '')} |`)
      .join('\n');
    const limitRows = results.filter((result) => result.status === 'LIMIT')
      .map((result) => `- \`${result.id}\`: ${result.detail} — bằng chứng: ${result.evidence || 'xem log'}`)
      .join('\n');
    const table = [
      `\n## WEB-004-WEBKIT-FIREFOX · ${label}\n`,
      `- Kết quả: **${summary.PASS}/${summary.total} đạt**, ${summary.LIMIT} giới hạn engine, ${summary.FAIL} hỏng, ${summary.SKIP} bỏ; ${(durationMs / 1000).toFixed(1)} s`,
      `- \`navigator.storage.estimate()\`: ${storageText}`,
      '',
      '| Kiểm | Nội dung | Kết quả |',
      '|---|---|---|',
      rows,
    ];
    if (limitRows) table.push('', '### Giới hạn engine đã đánh dấu', '', limitRows);
    if (teardownErrors.length) {
      table.push('', '### Lỗi phát sinh khi bộ kiểm tự đóng tab (không tính là hỏng app)', '',
        ...teardownErrors.slice(0, 20).map((item) =>
          `- \`${item.step || '?'}\` tab #${item.pageId}: ${item.message}`));
    }
    if (consoleErrors.length || failedRequests.length) {
      const detailRows = [
        ...consoleErrors.slice(0, 20).map((item) =>
          `- console.error \`${item.step || '?'}\`: ${item.text}${item.url ? ` @ ${item.url}` : ''}`),
        ...failedRequests.slice(0, 20).map((item) =>
          `- request failed \`${item.step || '?'}\`: ${item.url} (${item.error})`),
        ...httpErrors.slice(0, 20).map((item) =>
          `- HTTP ${item.status} \`${item.step || '?'}\`: ${item.url}`),
      ];
      table.push('', '### Lỗi console / request ghi được trong phiên', '', ...detailRows);
    }
    fs.appendFileSync(process.env.GITHUB_STEP_SUMMARY, `${table.join('\n')}\n`);
  }
}

function escapeCell(text) {
  return String(text).replace(/\|/g, '\\|').replace(/\n/g, ' ');
}

module.exports = {
  ENGINE_LABELS,
  EngineLimitation,
  builtAssets,
  measureStorage,
  runOfflineChecks,
  sha256_16,
  summarize,
};
