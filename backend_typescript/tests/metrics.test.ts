import { test } from 'node:test';
import assert from 'node:assert/strict';
import { classifyMetric, metricsSummary } from '../src/metrics.ts';

test('classify', () => {
  assert.equal(classifyMetric(3), 'low');
  assert.equal(classifyMetric(500), 'critical');
});

test('summary', () => {
  const s = metricsSummary([{ name: 'a', value: 3 }, { name: 'b', value: 80 }]);
  assert.equal(s.count, 2);
});
