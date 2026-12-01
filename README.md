# CRAN Scraper: R Packages, Downloads and Dependencies

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/cran-packages)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.0005%20per%20package-brightgreen)](#pricing)

**Export R packages from CRAN with title, version, publication date, monthly downloads, reverse dependencies, license, maintainer, authors, required R version, depends, imports, suggests, website, repository and bug tracker.** Search by keyword, list the most downloaded or newest packages, or look up names. No API key.

rlang was downloaded 2.2 million times last month. ggplot2 has 7,305 reverse dependencies.

**Try it now →** [apify.com/Turboextract/cran-packages](https://apify.com/Turboextract/cran-packages)

---

## Why this exists

- CRAN shows one package page at a time.
- Downloads and reverse dependencies sit on different sites.
- There is no export for a search or a daily list of new releases.
- R teams need package metadata, downloads and dependencies in one sheet.

---

## Who this is for

- **R users and data scientists** comparing packages before they pick one
- **Package maintainers** tracking downloads and reverse dependencies
- **Research software teams** auditing licenses and dependencies
- **Developer tool companies** mapping the R ecosystem
- **Researchers** studying open source in statistics and science

---

## What you get

```json
{
  "name": "terra",
  "title": "Spatial Data Analysis",
  "version": "1.9-60",
  "published": "2026-11-20",
  "downloadsLastMonth": 485884,
  "reverseDependencies": 625,
  "license": "GPL (>= 3)",
  "maintainer": "Robert J. Hijmans",
  "requiresR": ">= 3.5.0",
  "imports": ["Rcpp", "stats"],
  "needsCompilation": true,
  "website": "https://rspatial.org/",
  "bugReports": "https://github.com/rspatial/terra/issues",
  "url": "https://cran.r-project.org/package=terra"
}
```

The sample is shortened. Rows also include the description, authors, depends, suggests, linking to and repository.

---

## How it works

```mermaid
flowchart LR
    A[Search or names] --> B[CRAN package index]
    B --> C[Sort by downloads, date or dependents]
    C --> D[Filters]
    D --> E[Rows]
```

---

## Quick start

1. Click **Try for free**.
2. Add **Search** words, like `bayesian`, or **Package names**, like `dplyr`.
3. Pick a **Sort**: most downloaded, newest releases or most reverse dependencies.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~cran-packages/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"searchQueries": ["shiny"], "sort": "downloads", "maxResults": 100}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/cran-packages").call(run_input={"sort": "recent", "maxResults": 200})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["name"], row["published"], row["downloadsLastMonth"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `searchQueries` | spatial | Words in names, titles or descriptions |
| `packageNames` | – | Exact names, case sensitive |
| `sort` | downloads | Downloads, newest, reverse dependencies or relevance |
| `minDownloads` | 0 | Skip packages with fewer monthly downloads |
| `updatedWithinDays` | 0 | Only packages published in the last N days |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.0005 per package delivered.** 1,000 packages cost $0.50.

| Option | 1,000 packages |
|---|---|
| **CRAN Scraper** | **$0.50** |
| Writing your own R scripts | hours |
| Copying from CRAN pages by hand | days |

---

## Common use cases

- **Package choice**: downloads and dependents for every package on a topic
- **Release tracking**: every new CRAN release, daily
- **License audits**: licenses and dependencies for a whole project
- **Ecosystem maps**: the most depended on packages in R
- **Datasets**: R package metadata for research or AI

---

## Tips for best results

- Set **Sort** to `Newest releases` and **Published within days** to 1 for a daily feed of new CRAN releases.
- CRAN names are case sensitive: `data.table`, not `Data.Table`.
- Reverse dependencies count every CRAN package that depends on, imports or links to the package.

---

## Pairs well with

- [PyPI Scraper](https://apify.com/Turboextract/pypi-packages): Python packages with downloads
- [Anaconda Scraper](https://apify.com/Turboextract/anaconda-packages): conda-forge packages with downloads
- [PubMed Articles](https://apify.com/Turboextract/pubmed-articles): research papers by topic

---

## FAQ

**Do I need a key?** No. The actor uses the public CRAN package search from r-pkg.org.

**Where do downloads come from?** From the RStudio CRAN mirror logs, which are the standard measure of R package downloads.

**Does it include maintainer emails?** No. The actor keeps names and drops every email address.

**Does it cover archived packages?** No. It covers packages currently on CRAN.

**How fresh is the data?** New releases show up within hours. Downloads cover the last month.

---

## SEO keywords

CRAN scraper, R package downloads, CRAN API export, R package search, CRAN reverse dependencies, top R packages list, R library metadata, CRAN dataset

---

## Support

- Actor page: https://apify.com/Turboextract/cran-packages
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
