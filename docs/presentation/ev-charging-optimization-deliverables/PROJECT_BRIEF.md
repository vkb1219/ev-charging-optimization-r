# EV Charging Station Optimization (R) — Project Brief

> **Goal:** Use data-driven optimization to recommend **where to place EV charging stations** and/or **how to schedule charging** to reduce cost, congestion, and unmet demand.

## 1) What we built
This repository contains an end-to-end workflow that:
- Ingests and cleans input datasets (demand, traffic/population proxies, candidate sites, grid/price signals).
- Computes features and scores for candidate locations.
- Runs an optimization model (e.g., linear / mixed-integer) to select station locations and/or charging schedules.
- Produces repeatable results and visualizations for reporting.

## 2) Problem statement (plain English)
EV charging infrastructure is expensive and grid-constrained. Poor placement can create:
- Long queues / unmet demand
- Higher operating cost
- Overloaded local feeders or peak demand penalties

We frame this as an optimization problem: **choose station locations (and optionally charging plans) that maximize service coverage under cost and capacity constraints.**

## 3) Data inputs (typical)
Depending on your dataset, inputs may include:
- **Demand:** trips, EV registrations, charging sessions, or inferred demand by region/time
- **Candidate sites:** parking lots, retail sites, public land parcels, existing stations
- **Costs:** station installation cost, maintenance cost, electricity tariffs
- **Constraints:** max budget, max number of stations, capacity per station, coverage radius

> Replace/confirm with your actual files under `data/` and `config/`.

## 4) Method / model (high level)
A standard formulation is **Mixed-Integer Linear Programming (MILP)**:

**Decision variables**
- `x_i` = 1 if we build at candidate site `i`, else 0  
- (Optional) `y_{i,t}` = charging power assigned at site `i` and time `t`

**Objective (examples)**
- Minimize: installation + operating cost + unmet demand penalty
- Or maximize: covered demand / accessibility score

**Constraints (examples)**
- Budget cap
- Site capacity limits
- Coverage constraints (e.g., each demand zone covered by ≥1 selected station)
- Time-of-use charging limits / peak caps

## 5) What we solved / key outcomes
- Converted a real infrastructure planning question into a reproducible optimization pipeline.
- Produced transparent tradeoffs between **cost**, **coverage**, and **capacity**.
- Generated presentation-ready charts (demand patterns, site ranking, and scenario comparison).

> Tip: Paste your best headline numbers here (e.g., “Scenario B improves covered demand by X% at the same budget.”).

## 6) How to run (quick start)
1. **Clone** the repo and open R project.
2. Restore packages with `renv`:
   ```r
   renv::restore()
   ```
3. Run the main scripts in `R/` (order depends on your pipeline), for example:
   - `01_load_data.R`
   - `02_feature_engineering.R`
   - `03_optimize.R`
   - `04_visualize.R`
4. Outputs land in `reports/` (and optionally `docs/` / `slides/`).

## 7) Repo structure (suggested)
```
R/           # scripts
data/        # raw + processed data (consider git-lfs or .gitignore for big files)
config/      # parameters, scenario config
reports/     # generated reports/figures
docs/        # brief + any PDF
slides/      # PPTX
assets/      # images used in docs/slides
```

## 8) What to present (recommended narrative)
1. **Problem & constraints**
2. **Data** and how you turned it into demand / candidates
3. **Optimization model** (objective + constraints)
4. **Scenarios** (baseline vs optimized vs budget variants)
5. **Results & KPIs**
6. **Recommendations & next steps**

---

**Author:** Vamshi Krishna  
**Last updated:** Feb 2026
