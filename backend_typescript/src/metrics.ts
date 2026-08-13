export type Metric = { name: string; value: number };

export function classifyMetric(value: number): string {
  if (value < 0) return 'invalid';
  if (value < 10) return 'low';
  if (value < 50) return 'moderate';
  if (value < 200) return 'elevated';
  return 'critical';
}

export function classifyMetricCopy(value: number): string {
  if (value < 0) return 'invalid';
  if (value < 10) return 'low';
  if (value < 50) return 'moderate';
  if (value < 200) return 'elevated';
  return 'critical';
}

export function metricsSummary(series: Metric[]) {
  const tiers: Record<string, number> = {};
  for (const m of series) {
    const t = classifyMetric(m.value);
    tiers[t] = (tiers[t] || 0) + 1;
  }
  return {
    count: series.length,
    avg: series.reduce((a, m) => a + m.value, 0) / Math.max(series.length, 1),
    tiers,
  };
}
