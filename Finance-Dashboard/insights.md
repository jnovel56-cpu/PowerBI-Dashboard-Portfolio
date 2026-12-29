# CFO Analytics Dashboard — Detailed Insights

> Sample/simulated data. Screenshot: `cfo-analytics-dashboard.jpg` (add to this folder).

## KPI Summary
| KPI | Value | Target | Variance |
|---|---|---|---|
| Revenue | 135.8K | 75.5K | +80% |
| Total COGS | 22.0K | 18.34K | +20% |
| Gross Profit | 124.2K | 103.5K | +20% |
| Gross Profit % | 96.54% | 48.27% | +48.27 pts |
| Net Profit | 123.7K | 95.1K | +30% |
| Net Profit % | 96.15% | 38.62% | +57.53 pts |

## Insights
1. **Revenue outperformance:** +80% vs target is the headline. Because COGS rose only +20%, incremental revenue dropped through to profit — classic operating leverage.
2. **Margin quality:** Gross margin 96.54% and net margin 96.15% differ by only 0.39 pts, meaning operating expenses are tiny relative to revenue in this sample. In live data, a widening gap = opex creep.
3. **Seasonality:** Operating/net profit bars peak in March, August and December across Q1–Q4, with gross profit % holding roughly 82–86% monthly. Planning implication: stock, staffing and cash buffers should be built before peak months.
4. **Segment mix:** Consumer is the largest segment, Corporate second, Home Office third. Risk: dependence on Consumer volume. Opportunity: Corporate upsell for margin stability.
5. **Expense concentration:** Furniture (72.35K) and Technology (69.07K) dominate Office Supplies (59.66K). A 5% saving in the top two beats a 10% saving in the smallest.
6. **Sales momentum:** Total Sales card shows strong growth vs prior period; the sparkline (Gross Profit / Revenue / Net Profit) lets executives spot divergence — e.g. revenue up but net profit flat = cost problem.

## Design Decisions
- Left navigation: Overview / Income Statement / Balance Sheet tabs
- Global slicers: State/City, Category/Sub-category, Year/Month, MTD/QTD
- KPI cards always show value + target + variance % — no number without context
- Combo charts: bars for value, line for % — trend and efficiency in one view

## Questions This Dashboard Answers
- Are we beating target, and is the growth profitable?
- Which months/quarters drive profit?
- Which segment and expense category need action?
