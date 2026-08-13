import { serve } from '@hono/node-server';
import { Hono } from 'hono';
import { metricsSummary, classifyMetric } from './metrics.js';

const app = new Hono();
const series = [
  { name: 'latency', value: 120 },
  { name: 'errors', value: 3 },
];

app.get('/health', (c) => c.json({ status: 'ok' }));
app.get('/api/metrics/summary', (c) => c.json(metricsSummary(series)));
app.post('/api/metrics', async (c) => {
  const body = await c.req.json();
  const row = { name: String(body.name || 'custom'), value: Number(body.value || 0) };
  series.push({ ...row });
  return c.json({ ...row, tier: classifyMetric(row.value) });
});

const port = Number(process.env.PORT || 8787);
serve({ fetch: app.fetch, port });
console.log('PulseBoard Metrics API on', port);
