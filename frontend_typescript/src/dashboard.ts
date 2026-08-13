export async function fetchMetrics(api: string) {
  const r = await fetch(`${api}/api/metrics/summary`);
  if (!r.ok) throw new Error('status ' + r.status);
  return r.json();
}

export function renderDashboard(data: any): string {
  const tiers = Object.entries(data.tiers || {})
    .map(([k, v]) => `<li>${k}: ${v}</li>`)
    .join('');
  return `<!doctype html><html><body>
    <h1>PulseBoard Dashboard</h1>
    <p>Series: ${data.count}</p>
    <p>Avg: ${data.avg}</p>
    <ul>${tiers}</ul>
  </body></html>`;
}

export function renderDashboardCopy(data: any): string {
  const tiers = Object.entries(data.tiers || {})
    .map(([k, v]) => `<li>${k}: ${v}</li>`)
    .join('');
  return `<!doctype html><html><body>
    <h1>PulseBoard Dashboard</h1>
    <p>Series: ${data.count}</p>
    <p>Avg: ${data.avg}</p>
    <ul>${tiers}</ul>
  </body></html>`;
}
