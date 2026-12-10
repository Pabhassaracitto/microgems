'use strict';

// WEB-004-WEBKIT-FIREFOX: điểm vào của bộ kiểm offline web.
//
//   WEB_E2E_BROWSER=chromium|webkit|firefox node test_e2e/offline.spec.cjs
//
// Cùng một kịch bản kiểm (test_e2e/offline-checks.cjs) chạy trên cả ba engine.
// Mặc định chromium để lệnh cũ không đổi hành vi.

const fs = require('node:fs');
const path = require('node:path');
const playwright = require('playwright');

const { runOfflineChecks, ENGINE_LABELS } = require('./offline-checks.cjs');

const engine = (process.env.WEB_E2E_BROWSER || 'chromium').trim().toLowerCase();
if (!ENGINE_LABELS[engine]) {
  console.error(`WEB_E2E_BROWSER không hợp lệ: ${engine} (chỉ nhận: ${Object.keys(ENGINE_LABELS).join(', ')})`);
  process.exit(2);
}

const appUrl = new URL(process.env.WEB_E2E_BASE_URL || 'http://127.0.0.1:4173/microgems/');
if (!appUrl.pathname.endsWith('/')) appUrl.pathname += '/';
const buildRoot = path.resolve(process.env.WEB_BUILD_DIR || 'build/web');

function launchOptions() {
  const options = { headless: true };
  if (engine === 'chromium') {
    options.args = ['--no-sandbox'];
    if (process.env.CHROMIUM_EXECUTABLE_PATH) {
      options.executablePath = process.env.CHROMIUM_EXECUTABLE_PATH;
    }
  }
  return options;
}

function withTimeout(promise, milliseconds, label) {
  let timer;
  const timeout = new Promise((resolve, reject) => {
    timer = setTimeout(() => reject(new Error(`${label} quá ${milliseconds / 1000} s`)), milliseconds);
  });
  return Promise.race([promise, timeout]).finally(() => clearTimeout(timer));
}

async function run() {
  const browser = await playwright[engine].launch(launchOptions());
  console.log(`WEB-004 ${ENGINE_LABELS[engine]}: browser ${browser.version()} · build ${buildRoot}`);
  const context = await browser.newContext({ serviceWorkers: 'allow' });
  try {
    const { summary } = await runOfflineChecks({ engine, browser, context, appUrl, buildRoot });
    if (!summary.ok) process.exitCode = 1;
  } finally {
    // Một bước có thể đã timeout và còn promise treo trong trang. Hẹn giờ thoát
    // TRƯỚC khi dọn dẹp, vì chính bước dọn dẹp cũng có thể treo.
    forceExitSoon();
    await withTimeout(context.close(), 15000, 'đóng context').catch(() => {});
    await withTimeout(browser.close(), 15000, 'đóng browser').catch(() => {});
    await withTimeout(fetch(new URL('/__e2e__/delay?ms=0', appUrl.origin)), 5000, 'reset delay')
      .catch(() => {});
  }
}

// Bước treo có thể để lại handle trong Node; quá 30 s thì tự thoát để job CI
// không treo tới trần 45 phút, vẫn giữ đúng mã thoát.
function forceExitSoon() {
  setTimeout(() => process.exit(process.exitCode || 0), 30000).unref();
}

if (!fs.existsSync(buildRoot)) {
  console.error(`::error title=WEB-004 ${ENGINE_LABELS[engine]}::không thấy build web tại ${buildRoot}`);
  process.exit(2);
}

run().catch((error) => {
  const detail = String(error && error.stack ? error.stack : error)
    .replace(/%/g, '%25')
    .replace(/\r/g, '%0D')
    .replace(/\n/g, '%0A');
  console.error(`WEB-004 ${ENGINE_LABELS[engine]} E2E failed:`, error);
  console.log(`::error title=WEB-004 ${ENGINE_LABELS[engine]} không chạy được::${detail.slice(0, 60000)}`);
  process.exitCode = 1;
  forceExitSoon();
});
