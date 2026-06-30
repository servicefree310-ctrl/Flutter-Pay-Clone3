import http from 'node:http';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const FLUTTER_BUILD = path.resolve(__dirname, '../../flutter-gpay-app/build/web');

const PORT = process.env.PORT;
if (!PORT) throw new Error('PORT env var required');

const MIME = {
  '.html': 'text/html',
  '.js':   'application/javascript',
  '.css':  'text/css',
  '.png':  'image/png',
  '.jpg':  'image/jpeg',
  '.svg':  'image/svg+xml',
  '.ico':  'image/x-icon',
  '.json': 'application/json',
  '.wasm': 'application/wasm',
  '.map':  'application/json',
  '.ttf':  'font/ttf',
  '.woff': 'font/woff',
  '.woff2':'font/woff2',
};

http.createServer((req, res) => {
  // strip query string
  let urlPath = req.url.split('?')[0];

  // map to file
  let filePath = path.join(FLUTTER_BUILD, urlPath);

  // if directory or no extension → serve index.html (SPA fallback)
  if (!path.extname(filePath) || fs.existsSync(filePath) && fs.statSync(filePath).isDirectory()) {
    filePath = path.join(FLUTTER_BUILD, 'index.html');
  }

  fs.readFile(filePath, (err, data) => {
    if (err) {
      // fallback to index.html for SPA routing
      fs.readFile(path.join(FLUTTER_BUILD, 'index.html'), (e2, html) => {
        if (e2) { res.writeHead(404); res.end('Not found'); return; }
        res.writeHead(200, { 'Content-Type': 'text/html', 'Cache-Control': 'no-cache' });
        res.end(html);
      });
      return;
    }
    const ext = path.extname(filePath);
    const mime = MIME[ext] || 'application/octet-stream';
    const cache = ext === '.html' ? 'no-cache' : 'public, max-age=3600';
    res.writeHead(200, { 'Content-Type': mime, 'Cache-Control': cache });
    res.end(data);
  });
}).listen(Number(PORT), '0.0.0.0', () => {
  console.log(`Flutter web app running on port ${PORT}`);
});
