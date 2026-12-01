"""CRAN Scraper - Python example.

pip install apify-client
export APIFY_TOKEN=your_token
"""
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

# Shiny packages by downloads
run = client.actor("Turboextract/cran-packages").call(run_input={
    "searchQueries": [
        "shiny"
    ],
    "sort": "downloads",
    "maxResults": 100
})

# Stream every item
for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item.get("name"), item.get("version"), item.get("downloadsLastMonth"))

# Or fetch one page of items
page = client.dataset(run["defaultDatasetId"]).list_items(limit=100)
print(f"{page.total} items in dataset")
