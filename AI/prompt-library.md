# 📚 Prompt Library — MIS & Data Analyst

Copy-paste prompts I use with Claude and ChatGPT. Replace brackets with your details; use sample data only.

## DAX measure
```text
You are a senior Power BI developer. Tables: [schema]. Business rule: [rule].
Write a DAX measure for [KPI]. Handle blanks and divide-by-zero.
Explain each function and give one test scenario with expected result.
```

## SQL query
```text
You are a SQL expert ([dialect]). Tables: [schema].
Write a query for [requirement]. Use CTEs, comment each step,
and show how to validate the total against the source table.
```

## Variance commentary
```text
You are a Finance MIS analyst. Here is a KPI table: [paste sample table].
Write management commentary: headline, drivers, risks, next actions.
Do not invent numbers. Flag anything that looks inconsistent.
```

## Excel formula
```text
Excel 365. Columns: [describe]. I need a formula to [goal].
Give the formula, explain it in simple words, and handle errors/blanks.
```

## Dashboard critique
```text
You are a BI design expert. Audience: [CFO/ops]. KPIs: [list]. Charts: [list].
Critique layout, hierarchy, colour and chart choices. Suggest a better layout.
```

## Python automation
```text
You are a Python data analyst. Input: [file/columns]. Task: [cleaning/report].
Write pandas code with comments, sample output, and validation checks
(row counts and totals before/after).
```

## Document summary
```text
Summarise this document into: executive summary (5 lines), key numbers table,
decisions, action items with owners/dates, risks. Quote exact figures only.
```
