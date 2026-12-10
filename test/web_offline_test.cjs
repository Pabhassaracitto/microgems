// Mô phỏng vòng đời Service Worker và HTTP Range bằng Node, không thay thế máy thật.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const vm = require('node:vm');
const fs = require('node:fs');
const path = require('node:path');
const source = fs.readFileSync('web/sw.js', 'utf8');
const scope = 'https://example.test/microgems/';

function encodeManifestValue(value) {
  if (typeof value === 'string') {
    const text = Buffer.from(value, 'utf8');
    assert(text.length < 254);
    return Buffer.concat([Buffer.from([7, text.length]), text]);
  }
  if (Array.isArray(value)) {
    assert(value.length < 254);
    return Buffer.concat([Buffer.from([12, value.length]), ...value.map(encodeManifestValue)]);
  }
  if (value && typeof value === 'object') {
    const entries = Object.entries(value);
    assert(entries.length < 254);
    return Buffer.concat([
      Buffer.from([13, entries.length]),
      ...entries.flatMap(([key, child]) => [encodeManifestValue(key), encodeManifestValue(child)])
    ]);
  }
  throw new TypeError(`Unsupported test manifest value: ${value}`);
}

const manifestBase64 = encodeManifestValue({
  'assets/audio/a.mp3': [{ asset: 'assets/audio/a.mp3' }],
  'assets/audio/b.mp3': [{ asset: 'assets/audio/b.mp3' }],
  'assets/bits/a.webp': [{ asset: 'assets/bits/a.webp' }],
  'assets/audio/nested/not-flat.mp3': [{ asset: 'assets/audio/nested/not-flat.mp3' }],
  'assets/audio/ignored.ogg': [{ asset: 'assets/audio/ignored.ogg' }],
}).toString('base64');

function harness({ version = 'a'.repeat(64), failPath, quota = false, failAfterAudio = Infinity } = {}) {
  const listeners = {};
  const stores = new Map();
  const requests = [];
  let offline = false;
  let audioFetches = 0;
  let audioFailureLimit = failAfterAudio;
  const caches = {
    async open(name) {
      if (!stores.has(name)) stores.set(name, new Map());
      const store = stores.get(name);
      return {
        async match(key) { return store.get(String(key))?.clone(); },
        async put(key, response) {
          if (quota) throw new Error('quota');
          assert.notEqual(response.status, 206);
          store.set(String(key), response.clone());
        }
      };
    },
    async keys() { return [...stores.keys()]; },
    async delete(name) { return stores.delete(name); }
  };
  const context = vm.createContext({
    URL, Request, Response, Headers, Set, Uint8Array, TextDecoder, atob,
    console: { warn() {} }, caches,
    self: {
      location: { href: `${scope}sw.js?build=${version}` },
      registration: { scope },
      clients: { async claim() {} },
      addEventListener(name, listener) { listeners[name] = listener; }
    },
    async fetch(input) {
      const url = typeof input === 'string' ? input : input.url;
      requests.push(url);
      if (offline) throw new Error('offline');
      if (url.endsWith(failPath || '---')) return new Response('', { status: 404 });
      if (url.endsWith('assets/assets/data/index.json')) {
        return Response.json({ bits: ['assets/data/a.json'] });
      }
      if (url.endsWith('assets/FontManifest.json')) {
        return Response.json([{ fonts: [{ asset: 'assets/fonts/a.ttf' }] }]);
      }
      if (url.endsWith('assets/AssetManifest.bin.json')) {
        return Response.json(manifestBase64);
      }
      if (url.endsWith('.mp3')) {
        if (typeof input !== 'string') assert.equal(input.headers.get('Range'), null);
        audioFetches += 1;
        if (audioFetches > audioFailureLimit) throw new Error('offline');
        return new Response('0123456789', { headers: { 'Content-Type': 'audio/mpeg' } });
      }
      if (url.endsWith('.webp')) {
        return new Response('image', { headers: { 'Content-Type': 'image/webp' } });
      }
      return new Response(url);
    }
  });
  vm.runInContext(source, context);
  async function lifecycle(name) {
    let task;
    listeners[name]({ waitUntil(promise) { task = promise; } });
    await task;
  }
  async function request(relative, options) {
    let task;
    listeners.fetch({
      request: new Request(new URL(relative, scope), options),
      respondWith(promise) { task = promise; }
    });
    return task;
  }
  async function message(type) {
    let task;
    const messages = [];
    const port = { postMessage(value) { messages.push(value); } };
    listeners.message({
      data: { type },
      ports: [port],
      source: { postMessage(value) { messages.push(value); } },
      waitUntil(promise) { task = promise; }
    });
    await task;
    return messages;
  }
  return {
    context, stores, requests, lifecycle, request, message,
    setOffline(value = true) { offline = value; },
    setPackFailureAfter(value) { audioFailureLimit = value; },
    clearRequests() { requests.length = 0; }
  };
}

test('precache shell/data/font, không tải audio/ảnh; offline reload ở /microgems/', async () => {
  const h = harness();
  await h.lifecycle('install');
  assert(h.requests.includes(`${scope}assets/assets/data/a.json`));
  assert(h.requests.includes(`${scope}assets/assets/fonts/a.ttf`));
  assert(!h.requests.some(url => url.includes('/audio/') || url.includes('/bits/')));
  h.setOffline();
  assert.equal(await (await h.request('assets/assets/data/a.json')).text(), `${scope}assets/assets/data/a.json`);
  const result = await vm.runInContext(`cachedResponse({url: '${scope}deep/link', mode: 'navigate', headers: new Headers()})`, h.context);
  assert.equal(await result.text(), `${scope}index.html`);
});

test('thiếu file shell: install thất bại và xóa cache chưa hoàn chỉnh', async () => {
  const h = harness({ failPath: 'main.dart.js' });
  await assert.rejects(h.lifecycle('install'), /main.dart.js/);
  assert.equal(h.stores.size, 0);
});

test('hash bắt buộc; cleanup chỉ cache riêng scope, không xóa cache app khác', async () => {
  await assert.rejects(harness({ version: 'manual-v1' }).lifecycle('install'), /SHA-256/);
  const h = harness();
  h.stores.set(`microgems:${scope}:old`, new Map());
  h.stores.set('other-app', new Map());
  h.stores.set('microgems:https://example.test/other/:old', new Map());
  await h.lifecycle('install');
  await h.lifecycle('activate');
  assert(!h.stores.has(`microgems:${scope}:old`));
  assert(h.stores.has('other-app'));
  assert(h.stores.has('microgems:https://example.test/other/:old'));
});

test('audio cache-first, tải trọn rồi trả Range kể cả khi offline', async () => {
  const h = harness();
  let result = await h.request('assets/assets/audio/a.mp3', { headers: { Range: 'bytes=2-5' } });
  assert.equal(result.status, 206);
  assert.equal(result.headers.get('Content-Range'), 'bytes 2-5/10');
  assert.equal(await result.text(), '2345');
  h.setOffline();
  result = await h.request('assets/assets/audio/a.mp3', { headers: { Range: 'bytes=-3' } });
  assert.equal(await result.text(), '789');
  result = await h.request('assets/assets/audio/a.mp3', { headers: { Range: 'bytes=40-' } });
  assert.equal(result.status, 416);
  assert.equal(await (await h.request('assets/assets/audio/a.mp3')).text(), '0123456789');
  assert.equal(h.requests.length, 1);
  await assert.rejects(h.request('assets/assets/audio/unheard.mp3'), /offline/);
});

test('starter pack bỏ qua tệp đã cache, giữ phần hoàn tất khi lỗi và chỉ tải phần thiếu khi tiếp tục', async () => {
  const h = harness({ failAfterAudio: 1 });
  await h.lifecycle('install');

  const interruptedMessages = await h.message('starter-pack');
  const interrupted = interruptedMessages.at(-1);
  assert.equal(interrupted.type, 'starter-pack-error');
  assert.equal(interrupted.done, 1);
  assert.equal(interrupted.total, 3);
  assert.equal(interrupted.bytes, 10);
  assert(h.stores.size > 0, 'lỗi giữa chừng không được xóa cache');

  const status = (await h.message('starter-pack-status')).at(-1);
  assert.equal(status.type, 'starter-pack-status');
  assert.equal(status.done, 1);
  assert.equal(status.total, 3);
  assert.equal(status.bytes, 10);

  h.clearRequests();
  h.setPackFailureAfter(Infinity);
  const completed = (await h.message('starter-pack')).at(-1);
  assert.equal(completed.type, 'starter-pack-complete');
  assert.equal(completed.done, 3);
  assert.equal(completed.total, 3);
  assert.equal(completed.bytes, 25);

  const mediaRequests = h.requests.filter((url) =>
    url.includes('/assets/assets/audio/') || url.includes('/assets/assets/bits/'));
  assert.deepEqual(mediaRequests, [
    `${scope}assets/assets/audio/b.mp3`,
    `${scope}assets/assets/bits/a.webp`,
  ]);
});

test('cache quota không chặn phát online; bỏ qua origin khác, POST, API và no-store', async () => {
  const h = harness({ quota: true });
  assert.equal(await (await h.request('assets/assets/audio/a.mp3')).text(), '0123456789');
  assert.equal(await h.request('https://other.test/microgems/main.dart.js'), undefined);
  assert.equal(await h.request('main.dart.js', { method: 'POST' }), undefined);
  assert.equal(await h.request('api/private'), undefined);
  assert.equal(await h.request('flutter_bootstrap.js', { cache: 'no-store' }), undefined);
});

test('localURL chặn asset index vượt scope', () => {
  const h = harness();
  assert.throws(() => vm.runInContext("localURL('../secret')", h.context), /scope/);
});

test('index dùng loader riêng, không gọi bootstrap mặc định; JS hợp lệ sau thay token', () => {
  const html = fs.readFileSync('web/index.html', 'utf8');
  assert(!html.includes('src="flutter_bootstrap.js"'));
  assert(html.includes('{{flutter_build_config}}'));
  const script = html.match(/<script>([\s\S]*?)<\/script>/)[1];
  new vm.Script(script.replace('{{flutter_js}}', '').replace('{{flutter_build_config}}', ''));
  assert(script.includes("digest('SHA-256'"));
  assert(script.includes("new URL('canvaskit/', document.baseURI)"));
  const manifest = JSON.parse(fs.readFileSync('web/manifest.json'));
  assert.equal(manifest.lang, 'vi');
  assert.equal(manifest.theme_color, '#5B4A3F');
});

test('bản build thực có đầy đủ shell và font/data được tham chiếu', { skip: !process.env.WEB_BUILD_DIR }, () => {
  const build = process.env.WEB_BUILD_DIR;
  const h = harness();
  const shell = vm.runInContext('[...SHELL]', h.context);
  const data = JSON.parse(fs.readFileSync(path.join(build, 'assets/assets/data/index.json')));
  const fonts = JSON.parse(fs.readFileSync(path.join(build, 'assets/FontManifest.json')));
  const paths = [...shell, ...data.bits.map(p => `assets/${p}`),
    ...fonts.flatMap(f => f.fonts.map(font => `assets/${font.asset}`))];
  for (const file of paths) assert(fs.existsSync(path.join(build, file)), `Thiếu shell ${file}`);
  const html = fs.readFileSync(path.join(build, 'index.html'), 'utf8');
  assert(!html.includes('{{flutter_'));
  assert(html.includes('<base href="/microgems/">'));
  for (const [, script] of html.matchAll(/<script>([\s\S]*?)<\/script>/g)) new vm.Script(script);
});
