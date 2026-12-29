# DAX Measure Library

Measures used across the portfolio dashboards (sample model: Sales, Date, Targets).

## Core KPIs
```dax
Revenue = SUM ( Sales[Amount] )
Total COGS = SUM ( Sales[COGS] )
Gross Profit = [Revenue] - [Total COGS]
Gross Profit % = DIVIDE ( [Gross Profit], [Revenue] )
Net Profit = [Gross Profit] - [Operating Expenses]
Net Profit % = DIVIDE ( [Net Profit], [Revenue] )
Operating Expenses = SUM ( Expenses[Amount] )
```

## Target Variance
```dax
Revenue Target = SUM ( Targets[RevenueTarget] )
Revenue vs Target = [Revenue] - [Revenue Target]
Revenue vs Target % = DIVIDE ( [Revenue vs Target], [Revenue Target] )
KPI Status = IF ( [Revenue vs Target %] >= 0, "▲ Above target", "▼ Below target" )
```

## Time Intelligence
```dax
Revenue MTD = CALCULATE ( [Revenue], DATESMTD ( 'Date'[Date] ) )
Revenue QTD = CALCULATE ( [Revenue], DATESQTD ( 'Date'[Date] ) )
Revenue YTD = CALCULATE ( [Revenue], DATESYTD ( 'Date'[Date] ) )
Revenue PY = CALCULATE ( [Revenue], SAMEPERIODLASTYEAR ( 'Date'[Date] ) )
Revenue YoY % = DIVIDE ( [Revenue] - [Revenue PY], [Revenue PY] )
Revenue Rolling 3M =
CALCULATE ( [Revenue], DATESINPERIOD ( 'Date'[Date], MAX ( 'Date'[Date] ), -3, MONTH ) )
```

## Segment & Mix
```dax
Revenue Share % =
DIVIDE ( [Revenue], CALCULATE ( [Revenue], ALL ( Sales[Segment] ) ) )
Top Segment =
MAXX ( TOPN ( 1, VALUES ( Sales[Segment] ), [Revenue] ), Sales[Segment] )
```

## Receivables Ageing (Order-to-Cash)
```dax
Overdue Amount =
CALCULATE ( SUM ( Receivables[Outstanding] ),
    FILTER ( Receivables, Receivables[DueDate] < TODAY() ) )
DSO = DIVIDE ( SUM ( Receivables[Outstanding] ), [Revenue] ) * 365
```
