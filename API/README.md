# 🔌 API Integrations — Hands-on

Connecting analytics tools to live data sources with REST APIs: pull, clean, model, visualise, automate.

## What I build
| Integration | Use case | Tools |
|---|---|---|
| REST APIs (generic) | Sales, finance, CRM data into reports | Python `requests`, pagination, JSON → DataFrame |
| Power BI REST API | Refresh datasets, embed reports, manage workspaces | OAuth2, dataset refresh automation |
| Tableau REST API | Publish workbooks, refresh extracts, manage users | Personal Access Token, Tableau Server/Cloud |
| Google Sheets API | MIS inputs/outputs, shared trackers | Service account, gspread |
| GitHub API | Portfolio automation, repo analytics | REST, tokens via env vars |
| Claude / ChatGPT APIs | AI commentary on KPIs, summarisation | Prompt design, structured JSON output |

## Hands-on projection: automated MIS pipeline
```mermaid
sequenceDiagram
    participant S as Source System
    participant API as REST API
    participant Py as Python (requests)
    participant DB as Data Model
    participant BI as Power BI / Tableau
    participant AI as Claude / ChatGPT
    participant U as Leadership
    Py->>API: GET /sales?month=2026-12 (auth header)
    API-->>Py: JSON pages (paginated)
    Py->>Py: Clean, validate, deduplicate
    Py->>DB: Load tidy tables (CSV / SQL)
    DB->>BI: Refresh dataset / extract
    BI-->>U: Dashboard with KPIs & trends
    Py->>AI: Anonymised KPI summary
    AI-->>U: Variance commentary draft (human-verified)
```

## Principles
- Secrets in environment variables, never in code
- Handle pagination, rate limits (429), retries with backoff
- Validate totals after every load; log row counts
- No confidential data to AI APIs; anonymise first

## Working file
- [`Python/api-integration.py`](../Python/api-integration.py) — reusable client: auth headers, pagination, error handling, export to CSV/DataFrame.
