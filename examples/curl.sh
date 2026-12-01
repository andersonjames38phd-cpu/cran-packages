#!/usr/bin/env bash
# CRAN Scraper - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~cran-packages"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. Shiny packages by downloads (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "searchQueries": [
      "shiny"
    ],
    "sort": "downloads",
    "maxResults": 100
  }'

# 2. Exact packages (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "packageNames": [
      "dplyr",
      "data.table",
      "ggplot2"
    ]
  }'

# 3. New CRAN releases today (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "sort": "recent",
    "updatedWithinDays": 1,
    "maxResults": 200
  }'
