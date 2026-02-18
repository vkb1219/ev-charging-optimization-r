# EV Charging Station Optimization (Texas) — MSc Business Analytics (Academic Project)

This repo is an end-to-end, reproducible academic project that:
- Uses **geospatial + demand proxies** (traffic congestion events) to estimate EV-charging demand hot-spots in **Texas**
- Applies **K-Means clustering** to propose candidate station locations
- Compares **coverage** of proposed locations vs. existing stations
- Produces clean outputs: maps, tables, and a knitted HTML report

## Tech stack
- **R**: tidyverse, sf, geosphere, leaflet
- **Clustering**: kmeans, factoextra
- **Reproducibility**: renv
- **Reporting**: R Markdown

## Data (download from Kaggle)
This repo does **not** ship Kaggle data. You download it and place it in `data/raw/`.

Suggested Kaggle datasets:
- sobhanmoosavi/us-traffic-congestions-2016-2022  (demand proxy)
- devkambhampati/usa-alternative-fuel-stations    (existing stations)

Expected columns are configurable in `config/config.yml`.

---

## Run (real Kaggle data)
1) Setup packages:
```r
source("renv/activate.R")
renv::restore()
```

2) Download datasets via Kaggle CLI (optional, recommended):
```r
source("R/01_download_data.R")
```

3) Run full pipeline:
```r
source("R/run_all.R")
```

4) Knit report:
```r
rmarkdown::render("reports/ev_charging_optimization.Rmd")
```

Outputs:
- `outputs/tables/coverage_comparison.csv`
- `outputs/figures/demand_existing_proposed.png`
- `outputs/maps/tx_ev_optimization_map.html`
- `reports/ev_charging_optimization.html`

---

## Quick demo (no Kaggle)
Copy synthetic sample data into `data/processed/` and run from step 03:
```r
source("R/99_use_sample_data.R")
source("R/03_kmeans_optimization.R")
source("R/04_evaluate_coverage.R")
source("R/05_visualize.R")
```
