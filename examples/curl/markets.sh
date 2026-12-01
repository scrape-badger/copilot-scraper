#!/usr/bin/env bash
# List Bing markets with the ScrapeBadger Copilot Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/markets.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/copilot/list-markets

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/copilot/markets" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
