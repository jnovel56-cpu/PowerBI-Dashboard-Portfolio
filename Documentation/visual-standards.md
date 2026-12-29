# Visual Standards — Dashboard Design System

Professional, consistent design for Power BI, Tableau and reports. Palette matches the CFO Analytics dashboard (navy/teal).

## Colour Palette
| Role | Colour | Hex | Usage |
|---|---|---|---|
| Primary / Header | Deep Navy | #0B3C5D | Titles, navigation bars, table headers |
| Secondary | Teal | #1B9AAA | Primary KPI values, main chart series |
| Highlight | Bright Teal | #17BEBB | Selected states, secondary series |
| Accent | Gold | #F2C811 | Targets, benchmarks, callouts |
| Positive | Green | #1E9E6A | Above-target, growth |
| Negative | Red | #D64545 | Below-target, risk, overdue |
| Neutral text | Slate | #334155 | Body text, axis labels |
| Background | Light Grey | #F4F7F9 | Page/card background |
| Card | White | #FFFFFF | KPI cards, chart panels |

Rules: max 3 chart colours per visual; red/green only for variance; ensure contrast (navy/teal on white); colour-blind safe ordering navy → teal → gold.

## Typography
- Titles: Segoe UI Semibold / Tableau Book Bold, 16–20pt, navy
- KPI values: 24–32pt bold, teal/navy
- Labels: 10–11pt slate, sentence case
- Numbers: Indian/international grouping consistently, K/M suffixes, % to 2 decimals for margins

## Chart Choices
| Question | Chart |
|---|---|
| Trend over time | Line / area, bars for monthly + line for % |
| Part of whole (≤5 parts) | Donut / pie |
| Ranking / comparison | Horizontal bar, sorted descending |
| Target vs actual | KPI card + bullet/bar with target marker |
| Ageing / buckets | Stacked bar by bucket |
| Correlation | Scatter with trend line |
| Geographic | Filled map only with meaningful regions |

Avoid: 3D charts, dual axes without labels, pie with >5 slices, truncated axes on bars.

## Layout
- KPI cards row at top, filters left/top, detail below (F-pattern)
- Consistent margins, aligned grids, white cards on light grey
- Every visual: title = insight, subtitle = period/filter context
- RAG only where target exists; always show value + variance

## Accessibility
- Contrast ratio ≥ 4.5:1 for text
- Data labels on key points; tooltips with exact values
- Alt text / documentation for screenshots in portfolio
