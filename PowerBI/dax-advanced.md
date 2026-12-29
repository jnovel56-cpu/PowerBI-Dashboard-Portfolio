# Advanced DAX

```dax
Revenue = SUM(Sales[Amount])
Gross Margin % = DIVIDE([Revenue]-[COGS],[Revenue])
Revenue LY = CALCULATE([Revenue], SAMEPERIODLASTYEAR('Date'[Date]))
YoY % = DIVIDE([Revenue]-[Revenue LY],[Revenue LY])
Rolling 3M Revenue = CALCULATE([Revenue], DATESINPERIOD('Date'[Date], MAX('Date'[Date]), -3, MONTH))
Top Customer Share = DIVIDE(MAXX(TOPN(1, VALUES(Customer[Name]), [Revenue]), [Revenue]), [Revenue])
Receivables 90+ = CALCULATE(SUM(Receivables[Outstanding]), Receivables[DaysOverdue]>90)
DSO = DIVIDE([Receivables], [Revenue]) * 365
```
## Modelling rules
Star schema, marked date table, measures in a dedicated table,
no bidirectional filters unless justified, RLS by region where needed.
