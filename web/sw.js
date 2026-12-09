/* Offline app shell; ảnh/audio chỉ lưu sau khi được yêu cầu. */
'use strict';

// index.html truyền SHA-256 của flutter_bootstrap.js của đúng bản build.
const CACHE_VERSION = new URL(self.location.href).searchParams.get('build');
const CACHE_PREFIX = `microgems:${self.registration.scope}:`;
const CACHE_NAME = CACHE_PREFIX + CACHE_VERSION;
const BASE = self.registration.scope;
const SHELL = [
  './', 'index.html', 'main.dart.js', 'flutter.js', 'flutter_bootstrap.js',
  'manifest.json', 'favicon.png', 'icons/Icon-192.png', 'icons/Icon-512.png',
  'assets/AssetManifest.bin', 'assets/AssetManifest.bin.json',
  'assets/FontManifest.json', 'assets/assets/data/index.json',
  'canvaskit/canvaskit.js', 'canvaskit/canvaskit.wasm',
  'canvaskit/chromium/canvaskit.js', 'canvaskit/chromium/canvaskit.wasm',
];

function localURL(path) {
  const url = new URL(path, BASE);
  if (!url.href.startsWith(BASE)) throw new Error('Asset ngoài scope');
  return url.href;
}

self.addEventListener('install', (event) => {
  event.waitUntil((async () => {
    if (!/^[a-f0-9]{64}$/.test(CACHE_VERSION || '')) {
      throw new Error('Thiếu hash build SHA-256');
    }
    const cache = await caches.open(CACHE_NAME);
    try {
      // Không kích hoạt bản mới nếu thiếu bất kỳ phần nào của shell.
      const paths = new Set(SHELL);
      const fetchRequired = async (path) => {
        const response = await fetch(localURL(path), { cache: 'reload' });
        if (!response.ok || response.type === 'opaque') {
          throw new Error(`Không precache được ${path}: ${response.status}`);
        }
        await cache.put(localURL(path), response.clone());
        return response;
      };
      const [dataIndex, fontIndex] = await Promise.all([
        fetchRequired('assets/assets/data/index.json'),
        fetchRequired('assets/FontManifest.json'),
      ]);
      for (const path of (await dataIndex.json()).bits) paths.add(`assets/${path}`);
      for (const family of await fontIndex.json()) {
        for (const font of family.fonts) paths.add(`assets/${font.asset}`);
      }
      await Promise.all([...paths].map(fetchRequired));
      // Không skipWaiting: tab cũ tiếp tục dùng nguyên bộ shell cũ.
    } catch (error) {
      await caches.delete(CACHE_NAME);
      throw error;
    }
  })());
});

self.addEventListener('activate', (event) => {
  event.waitUntil((async () => {
    for (const name of await caches.keys()) {
      if (name.startsWith(CACHE_PREFIX) && name !== CACHE_NAME) await caches.delete(name);
    }
    await self.clients.claim();
  })());
});

async function rangeResponse(response, header) {
  const match = /^bytes=(\d*)-(\d*)$/.exec(header);
  if (!match || (!match[1] && !match[2])) return response;
  const bytes = await response.arrayBuffer();
  const length = bytes.byteLength;
  const start = match[1] ? Number(match[1]) : Math.max(0, length - Number(match[2]));
  const end = match[1] && match[2] ? Math.min(Number(match[2]), length - 1) : length - 1;
  if (start > end || start >= length) {
    return new Response(null, { status: 416, headers: { 'Content-Range': `bytes */${length}` } });
  }
  const headers = new Headers(response.headers);
  headers.set('Content-Range', `bytes ${start}-${end}/${length}`);
  headers.set('Content-Length', String(end - start + 1));
  headers.set('Accept-Ranges', 'bytes');
  return new Response(bytes.slice(start, end + 1), { status: 206, headers });
}

async function cachedResponse(request) {
  const cache = await caches.open(CACHE_NAME);
  const url = new URL(request.url);
  url.search = '';
  const key = request.mode === 'navigate' ? localURL('index.html') : url.href;
  let response = await cache.match(key);
  if (!response) {
    // Luôn tải trọn clip, không cache 206 (trình phát thường gửi Range).
    const headers = new Headers(request.headers);
    headers.delete('Range');
    response = await fetch(new Request(request, { headers }));
    if (response.ok && response.status === 200 && response.type !== 'opaque') {
      try {
        await cache.put(key, response.clone());
      } catch (error) {
        // Hết quota không được làm gián đoạn việc nghe khi online.
        console.warn('Không lưu offline được asset', error);
      }
    }
  }
  return request.headers.has('Range') && response.status === 200
    ? rangeResponse(response, request.headers.get('Range')) : response;
}

self.addEventListener('fetch', (event) => {
  const request = event.request;
  if (request.method !== 'GET' || !request.url.startsWith(BASE)) return;
  const path = new URL(request.url).pathname.slice(new URL(BASE).pathname.length);
  // Không cache API, origin khác hoặc yêu cầu cập nhật bootstrap của trang.
  if (request.cache === 'no-store') return;
  if (request.mode === 'navigate' || SHELL.includes(path) ||
      path.startsWith('assets/') || path.startsWith('canvaskit/')) {
    event.respondWith(cachedResponse(request));
  }
});
