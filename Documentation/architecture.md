# Portfolio Architecture

## Data Flow
```
Source systems / Excel / CSV
        │
        ▼
Power Query (clean, type, merge)
        │
        ▼
Star-schema data model (Fact + Dimensions + Date table)
        │
        ▼
DAX measures (KPIs, variance, time intelligence)
        │
        ▼
Report pages (Overview / Income Statement / Balance Sheet)
        │
        ▼
Executives — slicers, drill-down, MTD/QTD
```

## Modelling Standards
- Star schema: fact tables (Sales, Expenses, Receivables) + dimensions (Date, Segment, Category, Region)
- Dedicated Date table marked as date table for time intelligence
- Measures in a dedicated `_Measures` table, grouped by display folders
- No bidirectional filters unless justified; single-direction by default
- Hidden key columns; friendly names for report users

## Report Standards
- Every KPI card: value + target + variance
- Consistent theme: deep navy + teal accent, white canvas
- Slicers in a fixed left panel; navigation tabs for report sections
- Combo charts for value + %; donut only for share-of-total with ≤4 slices
- Tooltips and drill-through for detail without clutter

## Repository Structure
```
PowerBI-Dashboard-Portfolio/
├── README.md                  # Portfolio home with navigation tabs
├── Finance-Dashboard/         # CFO Analytics + insights.md
├── DAX/measures.md            # DAX measure library
├── SQL/                       # Finance MIS SQL samples
├── Python/                    # pandas analysis samples
└── Documentation/             # Architecture & standards
```
