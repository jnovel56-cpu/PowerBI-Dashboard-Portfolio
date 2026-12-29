# Tableau Dashboards

Interactive dashboards built with Tableau Desktop (projects in progress; screenshots/workbooks added as they complete).

## Dashboard types
- **Executive / KPI dashboards** — BANs (big numbers), target vs actual, RAG indicators
- **Sales performance** — trend, region/category drill-down, top customers/products
- **Finance** — P&L waterfall, margin bridge, variance analysis
- **Operations** — SLA, throughput, exception highlighting

## Techniques
- **LOD expressions** — FIXED / INCLUDE / EXCLUDE for customer-level and cohort calculations
- **Parameters** — dynamic measure selection, Top-N, what-if analysis
- **Dashboard actions** — filter, highlight, URL and set actions for drill-down storytelling
- **Table calculations** — running total, % of total, rank, moving average
- **Sets & groups**, dual-axis charts, map visualisations, custom tooltips

## LOD examples
```
// Sales per customer (fixed at customer level)
{ FIXED [Customer ID] : SUM([Sales]) }

// First order date per customer (cohort analysis)
{ FIXED [Customer ID] : MIN([Order Date]) }

// % of total sales by segment
SUM([Sales]) / { FIXED : SUM([Sales]) }

// New vs repeat customer flag
IF [Order Date] = { FIXED [Customer ID] : MIN([Order Date]) }
THEN "New" ELSE "Repeat" END
```

## Design standards
- One question per dashboard; KPIs top-left; filters consistent across sheets
- Colourblind-safe palette, labelled axes, tooltips with context
- Performance: extracts, context filters, minimise marks
