# Tableau Prep Builder — Data Preparation Flows

Reusable data-cleaning flows that turn raw finance/sales extracts into trusted, dashboard-ready data (projects in progress).

## Flow steps used
- **Input** — Excel, CSV, SQL Server / database extracts
- **Clean** — trim, fix case, split fields, replace nulls, remove duplicates, validate dates/numbers
- **Join** — inner/left joins on customer, product, region keys with join-result inspection
- **Union** — stack monthly files into one history table with source-file tracking
- **Pivot / Aggregate** — reshape wide MIS packs to tidy long format; group to month/region/category
- **Output** — Tableau extract (.hyper), CSV for Power BI, or published data source

## Example flow: monthly sales MIS
```
Monthly Excel files -> Union -> Clean (dates, amounts, region names)
-> Join product master -> Join region master
-> Aggregate to Month x Region x Category
-> Output extract for Tableau / Power BI dashboards
```

## Quality checks in every flow
- Row counts before/after each join (catch fan-out duplicates)
- Null and unmatched-key reports
- Amount reconciliation: flow total vs source total
- Data types enforced before output

## Why Prep?
Visual, auditable ETL — business users can trace every transformation, flows rerun monthly in minutes instead of manual Excel cleaning.
