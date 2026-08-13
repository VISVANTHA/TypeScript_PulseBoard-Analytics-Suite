import http from 'node:http';
import { fetchMetrics, renderDashboard } from './dashboard.ts';

const API = process.env.METRICS_API || 'http://127.0.0.1:8787';

const server = http.createServer(async (_req, res) => {
  try {
    const data = await fetchMetrics(API);
    const html = renderDashboard(data);
    res.writeHead(200, { 'Content-Type': 'text/html' });
    res.end(html);
  } catch (e: any) {
    res.writeHead(502, { 'Content-Type': 'text/plain' });
    res.end('backend unavailable: ' + e.message);
  }
});
server.listen(3001, '127.0.0.1', () => console.log('PulseBoard dashboard on 3001'));
