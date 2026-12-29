# Tableau Calculated Fields

```
// Profit margin
SUM([Profit]) / SUM([Sales])
// LOD: customer lifetime sales, independent of view filters
{ FIXED [Customer] : SUM([Sales]) }
// LOD: regional share denominator
{ EXCLUDE [Segment] : SUM([Sales]) }
// Cohort first order
{ FIXED [Customer] : MIN([Order Date]) }
// Running total / YoY table calcs
RUNNING_SUM(SUM([Sales]))
(ZN(SUM([Sales])) - LOOKUP(ZN(SUM([Sales])), -12)) / ABS(LOOKUP(ZN(SUM([Sales])), -12))
```
Parameters for metric switchers, actions for drill-down, Prep flows for clean extracts.
