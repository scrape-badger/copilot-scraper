// Measure brand visibility in an answer with the ScrapeBadger Copilot Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/brand-visibility.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/copilot/brand-visibility

const params = new URLSearchParams({
  prompt: 'What are the best noise cancelling headphones in 2026?',
  brand: 'Sony',
  domain: 'sony.com',
  competitors: 'Bose,Apple,Sennheiser',
  country: 'US',
  strict_country: 'true',
});

const response = await fetch(`https://scrapebadger.com/v1/copilot/brand-visibility?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(180000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
