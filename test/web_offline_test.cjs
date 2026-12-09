// Mô phỏng vòng đời Service Worker và HTTP Range bằng Node, không thay thế máy thật.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const vm = require('node:vm');
const fs = require('node:fs');
const path = require('node:path');
const source = fs.readFileSync('web/sw.js', 'utf8');
const scope = 'https://example.test/microgems/';

function harness({ version = 'a'.repeat(64), failPath, quota = false } = {}) {
  const listeners = {};
  const stores = new Map();
  const requests = [];
  let offline = false;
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
    URL, Request, Response, Headers, Set, console: { warn() {} }, caches,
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
      if (url.endsWith('.mp3')) {
        assert.equal(input.headers.get('Range'), null);
        return new Response('0123456789', { headers: { 'Content-Type': 'audio/mpeg' } });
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
  return { context, stores, requests, lifecycle, request, setOffline() { offline = true; } };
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
