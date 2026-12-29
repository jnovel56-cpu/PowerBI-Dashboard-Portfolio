# Advanced Excel — Finance MIS

## Core skills
- PivotTables/PivotCharts, slicers, calculated fields
- XLOOKUP/INDEX-MATCH, SUMIFS/COUNTIFS, dynamic arrays (FILTER, UNIQUE, SORT)
- Power Query: clean, unpivot, merge/append, parameterised month-end refresh
- Conditional formatting RAG, data validation, protected input sheets

## Useful formulas
```excel
=XLOOKUP(customer, Customers[ID], Customers[Name], "Not found")
=SUMIFS(Sales[Amount], Sales[Region], region, Sales[Month], month)
=IF(target=0,"", (actual-target)/target)   ' variance %
=FILTER(Sales, Sales[Amount]>10000)
```
## Month-end automation pattern
Raw export → Power Query clean → model tables → pivot dashboard → PDF pack.
Refresh in one click; manual copy-paste removed; totals reconciled to source.
