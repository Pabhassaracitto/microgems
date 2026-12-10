/* App shell offline; audio/ảnh starter pack tải theo yêu cầu. */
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

function normalizeAssetPath(path) {
  let normalized = String(path).replace(/^\.\//, '').replace(/^\/+/, '');
  if (!normalized.startsWith('assets/assets/')) {
    normalized = `assets/${normalized}`;
  }
  return normalized;
}

function decodeAssetManifestBinary(encoded) {
  const binary = atob(encoded);
  const bytes = Uint8Array.from(binary, (character) => character.charCodeAt(0));
  const state = { offset: 0 };
  const align = (boundary) => {
    while (state.offset % boundary !== 0) state.offset += 1;
  };
  const readByte = () => {
    if (state.offset >= bytes.length) throw new Error('AssetManifest.bin.json bị cắt');
    return bytes[state.offset++];
  };
  const readSize = () => {
    const marker = readByte();
    if (marker < 254) return marker;
    if (marker === 254) {
      align(2);
      const size = bytes[state.offset] | (bytes[state.offset + 1] << 8);
      state.offset += 2;
      return size;
    }
    align(4);
    const size = (bytes[state.offset] | (bytes[state.offset + 1] << 8) |
      (bytes[state.offset + 2] << 16) | (bytes[state.offset + 3] << 24)) >>> 0;
    state.offset += 4;
    return size;
  };
  const readValue = () => {
    const type = readByte();
    if (type === 7) {
      const length = readSize();
      const end = state.offset + length;
      if (end > bytes.length) throw new Error('Chuỗi AssetManifest.bin bị cắt');
      const value = new TextDecoder().decode(bytes.subarray(state.offset, end));
      state.offset = end;
      return value;
    }
    if (type === 12) {
      const length = readSize();
      const values = [];
      for (let index = 0; index < length; index += 1) values.push(readValue());
      return values;
    }
    if (type === 13) {
      const length = readSize();
      const value = Object.create(null);
      for (let index = 0; index < length; index += 1) {
        value[readValue()] = readValue();
      }
      return value;
    }
    throw new Error(`Kiểu dữ liệu AssetManifest.bin chưa hỗ trợ: ${type}`);
  };

  const manifest = readValue();
  if (state.offset !== bytes.length) throw new Error('AssetManifest.bin có dữ liệu thừa');
  return manifest;
}

function collectManifestPaths(value, paths) {
  if (typeof value === 'string') {
    paths.add(value);
    return;
  }
  if (Array.isArray(value)) {
    for (const child of value) collectManifestPaths(child, paths);
    return;
  }
  if (!value || typeof value !== 'object') return;
  for (const [key, child] of Object.entries(value)) {
    // AssetManifest.bin.json contains a base64 StandardMessageCodec map on web.
    // Also collect nested variant paths from compatible JSON manifest formats.
    if (typeof key === 'string') paths.add(key);
    collectManifestPaths(child, paths);
  }
}

async function starterPackFiles(cache) {
  const manifestURL = localURL('assets/AssetManifest.bin.json');
  let manifestResponse = await cache.match(manifestURL);
  if (!manifestResponse) {
    manifestResponse = await fetch(manifestURL);
    if (manifestResponse.ok && manifestResponse.type !== 'opaque') {
      await cache.put(manifestURL, manifestResponse.clone());
    }
  }
  if (!manifestResponse || !manifestResponse.ok) {
    throw new Error(`Không đọc được AssetManifest.bin.json: ${manifestResponse?.status || 0}`);
  }

  const manifestJSON = await manifestResponse.json();
  const manifest = typeof manifestJSON === 'string'
    ? decodeAssetManifestBinary(manifestJSON)
    : manifestJSON;
  const candidates = new Set();
  collectManifestPaths(manifest, candidates);
  const files = new Set();
  for (const candidate of candidates) {
    const path = normalizeAssetPath(candidate);
    if (/^assets\/assets\/audio\/[^/]+\.mp3$/.test(path) ||
        /^assets\/assets\/bits\/[^/]+\.webp$/.test(path)) {
      files.add(path);
    }
  }
  if (files.size === 0) {
    throw new Error('AssetManifest.bin.json không có audio MP3 hoặc ảnh WebP');
  }
  return [...files].sort();
}

async function responseBytes(response) {
  const contentLength = response.headers.get('Content-Length');
  if (contentLength !== null) {
    const header = Number(contentLength);
    if (Number.isFinite(header) && header >= 0) return header;
  }
  return (await response.clone().arrayBuffer()).byteLength;
}

async function packSnapshot(cache, files) {
  let done = 0;
  let bytes = 0;
  for (const path of files) {
    const response = await cache.match(localURL(path));
    if (response && response.status === 200) {
      done += 1;
      bytes += await responseBytes(response);
    }
  }
  return { done, total: files.length, bytes };
}

function messageSender(event) {
  const port = event.ports && event.ports[0];
  return (message) => {
    if (port) {
      port.postMessage(message);
    } else if (event.source && typeof event.source.postMessage === 'function') {
      event.source.postMessage(message);
    }
  };
}

async function handleStarterPack(event, send) {
  let state = { done: 0, total: 0, bytes: 0 };
  try {
    const cache = await caches.open(CACHE_NAME);
    const files = await starterPackFiles(cache);
    state = await packSnapshot(cache, files);
    send({ type: 'starter-pack-progress', ...state });

    // Tuần tự để giới hạn bộ nhớ và đảm bảo resume đúng ở ranh giới từng tệp.
    // Cache Storage chỉ ghi response hoàn chỉnh; lỗi giữa chừng không xóa file đã có.
    for (const path of files) {
      const url = localURL(path);
      const cached = await cache.match(url);
      if (cached && cached.status === 200) continue;

      const response = await fetch(url);
      if (!response.ok || response.status !== 200 || response.type === 'opaque') {
        throw new Error(`Không tải được ${path}: ${response.status}`);
      }
      const bytes = await responseBytes(response);
      await cache.put(url, response.clone());
      state = { done: state.done + 1, total: state.total, bytes: state.bytes + bytes };
      send({ type: 'starter-pack-progress', ...state });
    }
    send({ type: 'starter-pack-complete', ...state });
  } catch (error) {
    send({
      type: 'starter-pack-error',
      ...state,
      error: String(error && error.message ? error.message : error),
    });
  }
}

self.addEventListener('message', (event) => {
  const type = event.data && event.data.type;
  if (type !== 'starter-pack' && type !== 'starter-pack-status') return;

  const send = messageSender(event);
  const task = (async () => {
    try {
      if (type === 'starter-pack-status') {
        const cache = await caches.open(CACHE_NAME);
        const files = await starterPackFiles(cache);
        const state = await packSnapshot(cache, files);
        send({ type: 'starter-pack-status', ...state });
      } else {
        await handleStarterPack(event, send);
      }
    } catch (error) {
      send({
        type: 'starter-pack-error',
        done: 0,
        total: 0,
        bytes: 0,
        error: String(error && error.message ? error.message : error),
      });
    }
  })();
  event.waitUntil(task);
});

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
