// Simple static server for OpenClaw Canvas Dashboard
// Usage: node server.js
// Opens: http://127.0.0.1:8080/dashboard

const http      = require('http');
const fs        = require('fs');
const path      = require('path');
const PORT      = 8080;
const DIR       = __dirname;
const WORKSPACE = path.join(DIR, '..', 'workspace', 'shared');
const BOARD_JSON = path.join(WORKSPACE, 'board.json');
const PROJECTS_DIR = path.join(WORKSPACE, 'projects');

const MIME = {
  '.html': 'text/html; charset=utf-8',
  '.css':  'text/css',
  '.js':   'application/javascript',
  '.json': 'application/json',
  '.png':  'image/png',
  '.svg':  'image/svg+xml',
  '.ico':  'image/x-icon',
};

const server = http.createServer((req, res) => {
  // Route /dashboard and / both serve index.html
  let urlPath = req.url.split('?')[0];
  if (urlPath === '/dashboard' || urlPath === '/dashboard/' || urlPath === '/') {
    urlPath = '/index.html';
  }

  /* ── API: /api/board ── */
  if (urlPath === '/api/board') {
    fs.readFile(BOARD_JSON, 'utf8', (err, data) => {
      res.writeHead(err ? 500 : 200, {
        'Content-Type': 'application/json',
        'Cache-Control': 'no-cache',
        'Access-Control-Allow-Origin': '*'
      });
      res.end(err ? '{}' : data);
    });
    return;
  }

  /* ── API: /api/projects ── */
  if (urlPath === '/api/projects') {
    const QUEUE_JSON = path.join(WORKSPACE, 'queue.json');

    // Load queue.json to find completed pipelines
    fs.readFile(QUEUE_JSON, 'utf8', (qErr, qData) => {
      let completedProjects = new Set();
      if (!qErr && qData) {
        try {
          const msgs = JSON.parse(qData);
          msgs.forEach(m => {
            if (!m.project_id) return;
            // 3 ways to detect a completed pipeline for a project:
            if ((m.type === 'completion' && m.status === 'completed') ||
                (m.id && m.id.startsWith('msg-done-') && m.status === 'completed') ||
                (m.to === 'main' && m.from === 'reviewer' && m.status === 'completed')) {
              completedProjects.add(m.project_id);
            }
          });
        } catch(e) {}
      }

      fs.readdir(PROJECTS_DIR, (err, dirs) => {
        if (err) {
          res.writeHead(200, { 'Content-Type': 'application/json', 'Cache-Control': 'no-cache' });
          res.end('[]'); return;
        }
        const results = [];
        let pending = dirs.length;
        if (!pending) { send(results); return; }

        dirs.forEach(dir => {
          const reviewFile = path.join(PROJECTS_DIR, dir, 'review.md');
          const reqFile    = path.join(PROJECTS_DIR, dir, 'requirements.md');

          let reviewTxt = null, reqTxt = null, doneCount = 0;

          function onBothRead() {
            doneCount++;
            if (doneCount < 2) return;

            const numMatch  = dir.match(/^(\d+)-(.+)$/);
            const num       = numMatch ? numMatch[1] : dir;
            const slug      = numMatch ? numMatch[2] : dir;
            const titleCase = slug.replace(/-/g, ' ').replace(/\b\w/g, c => c.toUpperCase());
            const proj = { id: dir, num, title: titleCase, tags: slug.split('-') };

            // Short desc from requirements.md first non-heading line
            if (reqTxt) {
              const lines = reqTxt.split('\n').map(l => l.trim()).filter(l => l && !l.startsWith('#'));
              const first = lines[0] || '';
              proj.desc = first.length > 120 ? first.slice(0, 117) + '...' : first;
            } else {
              proj.desc = titleCase + ' — agentic pipeline project.';
            }

            proj.pipelineDone = completedProjects.has(dir);

            if (reviewTxt) {
              const scoreM       = reviewTxt.match(/\((\d+(?:\.\d+)?)\/10\)/);
              proj.score         = scoreM ? scoreM[1] : null;
              proj.needsRevision = /NEEDS REVISION/i.test(reviewTxt);
              proj.hasReview     = true;
              proj.approved      = !proj.needsRevision;
            } else {
              proj.score = null; proj.needsRevision = false;
              proj.approved = false; proj.hasReview = false;
            }

            results.push(proj);
            pending--;
            if (!pending) send(results.sort((a, b) => a.id.localeCompare(b.id)));
          }

          fs.readFile(reviewFile, 'utf8', (e, d) => { reviewTxt = d || null; onBothRead(); });
          fs.readFile(reqFile,    'utf8', (e, d) => { reqTxt    = d || null; onBothRead(); });
        });

        function send(data) {
          res.writeHead(200, {
            'Content-Type': 'application/json',
            'Cache-Control': 'no-cache',
            'Access-Control-Allow-Origin': '*'
          });
          res.end(JSON.stringify(data));
        }
      });
    });
    return;
  }

  const filePath = path.join(DIR, urlPath);

  // Security: stay within DIR
  if (!filePath.startsWith(DIR)) {
    res.writeHead(403); res.end('Forbidden'); return;
  }

  fs.readFile(filePath, (err, data) => {
    if (err) {
      res.writeHead(404, { 'Content-Type': 'text/plain' });
      res.end('Not found: ' + urlPath);
      return;
    }
    const ext  = path.extname(filePath).toLowerCase();
    const mime = MIME[ext] || 'application/octet-stream';
    res.writeHead(200, { 'Content-Type': mime });
    res.end(data);
  });
});

server.listen(PORT, '127.0.0.1', () => {
  console.log('');
  console.log('  ┌─────────────────────────────────────────────┐');
  console.log('  │  OpenClaw Dashboard Server                  │');
  console.log('  │                                             │');
  console.log('  │  http://127.0.0.1:' + PORT + '/dashboard         │');
  console.log('  │                                             │');
  console.log('  │  Press Ctrl+C to stop                       │');
  console.log('  └─────────────────────────────────────────────┘');
  console.log('');
});
