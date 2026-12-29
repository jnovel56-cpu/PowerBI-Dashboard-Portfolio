# 🟠 Claude Workflows — Advanced Use

Claude is my go-to for long documents, careful reasoning and polished writing.

## 1. Financial analysis & commentary
- Paste KPI table (sample/anonymised) → ask for variance commentary: what changed, likely drivers, questions to investigate, management-ready summary.
- Ask for three versions: 2-line executive summary, detailed analysis, email draft.

## 2. DAX & SQL generation
Prompt pattern: role + schema + business rule + expected output + edge cases.
Example: "You are a Power BI expert. Table Sales[Amount], Sales[Date], Calendar[Date]. Write a DAX measure for YoY growth handling blank prior year. Explain each function."
Then test in Power BI and reconcile with Excel pivot totals.

## 3. Dashboard design
- Describe audience (CFO/operations), KPIs and data → ask for layout, chart choices, colour palette, drill-down paths.
- Ask Claude to critique a dashboard screenshot description for clutter and hierarchy.

## 4. Document summarisation
- Long policy/report → summary, key numbers, action items, risks, deadlines table.

## 5. Code review
- Paste Python/SQL → ask for bugs, performance issues, readability, and a refactored version with comments.

## Quality checks I always run
- Totals reconcile to source system
- Dates/filters behave at month-end and leap year
- No confidential data shared; sample data only
