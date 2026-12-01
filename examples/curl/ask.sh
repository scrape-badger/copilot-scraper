#!/usr/bin/env bash
# Ask Copilot a question with the ScrapeBadger Copilot Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/ask.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/copilot/ask

curl -sS --max-time 180 -G "https://scrapebadger.com/v1/copilot/ask" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'prompt=What are the best noise cancelling headphones in 2026?' \
  --data-urlencode 'country=US' \
  --data-urlencode 'strict_country=true'
