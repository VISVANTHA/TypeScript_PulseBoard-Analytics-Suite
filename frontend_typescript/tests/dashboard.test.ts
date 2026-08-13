import { test } from 'node:test';
import assert from 'node:assert/strict';
import { renderDashboard } from '../src/dashboard.ts';

test('render', () => {
  const html = renderDashboard({ count: 2, avg: 10, tiers: { low: 1 } });
  assert.match(html, /Series: 2/);
});
