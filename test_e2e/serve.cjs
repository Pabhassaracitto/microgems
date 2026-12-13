'use strict';

const fs = require('node:fs');
const http = require('node:http');
const path = require('node:path');

const root = path.resolve(process.argv[2] || 'build/web');
const port = Number(process.env.PORT || 4173);
const mount = '/microgems/';
const mediaRequests = new Map();
let audioDelayMs = 0;

const mimeTypes = {
  '.html': 'text/html; charset=utf-8',
  '.js': 'text/javascript; charset=utf-8',
  '.json': 'application/json; charset=utf-8',
  '.wasm': 'application/wasm',
  '.css': 'text/css; charset=utf-8',
  '.png': 'image/png',
  '.webp': 'image/webp',
  '.jpg': 'image/jpeg',
  '.jpeg': 'image/jpeg',
  '.svg': 'image/svg+xml',
  '.mp3': 'audio/mpeg',
  '.ttf': 'font/ttf',
  '.otf': 'font/otf',
  '.bin': 'application/octet-stream',
};

function sendJson(response, status, body) {
  const content = Buffer.from(JSON.stringify(body));
  response.writeHead(status, {
    'Content-Type': 'application/json; charset=utf-8',
    'Content-Length': content.length,
    'Cache-Control': 'no-store',
  });
  response.end(content);
}

function wait(milliseconds) {
  return new Promise((resolve) => setTimeout(resolve, milliseconds));
}

const server = http.createServer(async (request, response) => {
  const url = new URL(request.url, `http://${request.headers.host || 'localhost'}`);
  if (url.pathname.startsWith('/__e2e__/')) {
    if (request.method !== 'GET') return sendJson(response, 405, { error: 'GET required' });
    if (url.pathname === '/__e2e__/health') return sendJson(response, 200, { ok: true });
    // WEB-005-WEBKIT-SW-FLAKE: trang quan sát rỗng nằm NGOÀI scope /microgems/.
    // Nó không phải client của Service Worker /microgems/ (nên không chặn bản
    // mới kích hoạt) nhưng cùng origin nên đọc được registration của scope đó.
    if (url.pathname === '/__e2e__/blank') {
      const page = Buffer.from('<!DOCTYPE html><meta charset="utf-8"><title>blank</title>');
      response.writeHead(200, {
        'Content-Type': 'text/html; charset=utf-8',
        'Content-Length': page.length,
        'Cache-Control': 'no-store',
      });
      return response.end(page);
    }
    if (url.pathname === '/__e2e__/stats/reset') {
      mediaRequests.clear();
      return sendJson(response, 200, { reset: true });
    }
    if (url.pathname === '/__e2e__/stats') {
      return sendJson(response, 200, {
        mediaRequests: Object.fromEntries(mediaRequests),
      });
    }
    if (url.pathname === '/__e2e__/delay') {
      const requested = Number(url.searchParams.get('ms') || 0);
      audioDelayMs = Number.isFinite(requested)
        ? Math.max(0, Math.min(1000, Math.floor(requested)))
        : 0;
      return sendJson(response, 200, { audioDelayMs });
    }
    return sendJson(response, 404, { error: 'Unknown test endpoint' });
  }

  if (!['GET', 'HEAD'].includes(request.method)) {
    response.writeHead(405, { Allow: 'GET, HEAD' });
    return response.end();
  }
  if (!url.pathname.startsWith(mount)) {
    response.writeHead(404);
    return response.end('Not found');
  }

  let relative;
  try {
    relative = decodeURIComponent(url.pathname.slice(mount.length));
  } catch (_) {
    response.writeHead(400);
    return response.end('Bad path');
  }
  const file = path.resolve(root, relative || 'index.html');
  if (file !== root && !file.startsWith(`${root}${path.sep}`)) {
    response.writeHead(403);
    return response.end('Forbidden');
  }

  let stat;
  try {
    stat = await fs.promises.stat(file);
  } catch (_) {
    response.writeHead(404, { 'Cache-Control': 'no-store' });
    return response.end('Not found');
  }
  if (!stat.isFile()) {
    response.writeHead(404);
    return response.end('Not found');
  }

  const requestPath = `${mount}${relative}`;
  if (/^\/microgems\/assets\/assets\/(?:audio\/[^/]+\.mp3|bits\/[^/]+\.webp)$/.test(requestPath) &&
      request.method === 'GET') {
    mediaRequests.set(requestPath, (mediaRequests.get(requestPath) || 0) + 1);
    if (requestPath.includes('/audio/') && audioDelayMs > 0) await wait(audioDelayMs);
  }

  response.writeHead(200, {
    'Content-Type': mimeTypes[path.extname(file).toLowerCase()] || 'application/octet-stream',
    'Content-Length': stat.size,
    'Cache-Control': 'no-store',
    'X-Content-Type-Options': 'nosniff',
  });
  if (request.method === 'HEAD') return response.end();
  fs.createReadStream(file).pipe(response);
});

server.listen(port, '0.0.0.0', () => {
  console.log(`MicroGems E2E server listening on http://0.0.0.0:${port}${mount}`);
});
