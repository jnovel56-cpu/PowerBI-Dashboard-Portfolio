<div align="center">

# Novel J — Data Analyst Portfolio

### Assistant Manager – MIS (Finance) · 8+ Years · Bengaluru, India

![Power BI](https://img.shields.io/badge/Power_BI-Expert-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![SQL](https://img.shields.io/badge/SQL-Advanced-336791?style=for-the-badge&logo=postgresql&logoColor=white)
![Excel](https://img.shields.io/badge/Excel-Advanced-217346?style=for-the-badge&logo=microsoftexcel&logoColor=white)
![Python](https://img.shields.io/badge/Python-Data_Analysis-3776AB?style=for-the-badge&logo=python&logoColor=white)
![DAX](https://img.shields.io/badge/DAX-Measures_%26_KPIs-ED8B00?style=for-the-badge)

**[LinkedIn](https://www.linkedin.com/in/novel-j-a63072a0/)** · **[GitHub](https://github.com/jnovel56-cpu)** · **[CFO Dashboard](Finance-Dashboard/)** · **[SQL Samples](SQL/)** · **[Python Samples](Python/)**

</div>

---

## 🧭 Navigation

| [👤 About](#-about) | [🛠️ Skills](#️-skills-matrix) | [📊 Projects](#-projects) | [💡 Insights](#-key-insights) | [🧮 DAX](#-dax-measures) | [🗺️ Roadmap](#️-roadmap) | [📬 Contact](#-contact) |
|---|---|---|---|---|---|---|

> **Note:** Dashboards in this portfolio use sample/simulated business data. Projects marked *Planned* are in progress; *Completed* projects include screenshots/documentation.

---

## 👤 About

Finance MIS professional with 8+ years turning operational and financial data into decisions. I build automated reporting and executive dashboards that replace manual month-end work, surface risks early, and give leadership one trusted view of performance.

**Core strengths:** MIS automation · KPI design · variance analysis · month-end reporting · dashboard storytelling

<details>
<summary><b>📌 What I do — click to expand</b></summary>

- Automate recurring MIS reports and cut manual effort
- Design KPI frameworks for finance, sales and operations
- Build Power BI dashboards with drill-downs, slicers and target tracking
- Analyse revenue, profitability, cost and receivables trends
- Partner with finance/operations leaders on data-driven decisions

</details>

---

## 🛠️ Skills Matrix

| Skill | Proficiency | Applied in |
|---|---|---|
| Power BI Desktop | ⭐⭐⭐⭐⭐ Expert | Executive & finance dashboards |
| DAX | ⭐⭐⭐⭐⭐ Expert | KPI measures, time intelligence, variance |
| Power Query | ⭐⭐⭐⭐ Advanced | ETL, data cleaning, model prep |
| Data Modelling | ⭐⭐⭐⭐ Advanced | Star schema, relationships, calendars |
| SQL | ⭐⭐⭐⭐ Advanced | Reporting datasets, ageing, aggregations |
| Advanced Excel | ⭐⭐⭐⭐⭐ Expert | Pivot models, automation, MIS packs |
| Python (pandas) | ⭐⭐⭐ Intermediate | Data cleaning, exploratory analysis |
| Finance MIS | ⭐⭐⭐⭐⭐ Expert | Month-end, budgeting, variance analysis |

---

## 📊 Projects

### 1. 🏦 CFO Analytics Dashboard — ✅ Completed
**[View project →](Finance-Dashboard/)** · **[Detailed insights →](Finance-Dashboard/insights.md)**

Executive finance overview with target tracking (sample data):

| KPI | Value | vs Target |
|---|---|---|
| Revenue | **135.8K** | Target 75.5K (**+80%**) |
| Total COGS | **22.0K** | Target 18.34K (+20%) |
| Gross Profit | **124.2K** | Target 103.5K (+20%) |
| Gross Profit % | **96.54%** | Target 48.27% |
| Net Profit | **123.7K** | Target 95.1K (**+30%**) |
| Net Profit % | **96.15%** | Target 38.62% |

**Views:** Operating Profit Over Time · Net Profit Over Time · Sales Performance Over Time · Sales by Segment (Consumer / Corporate / Home Office) · Expenses (Furniture / Technology / Office Supplies)
**Filters:** State/City · Category/Sub-category · Year/Month · MTD/QTD · Sections: Overview / Income Statement / Balance Sheet

<details>
<summary><b>🔍 Insights from this dashboard</b></summary>

- Revenue is running **80% above target** while COGS is only 20% above target — margin expansion is volume/mix-driven, not cost-driven.
- Gross and net margin both above 96% on sample data signals very low COGS and operating cost load; in production this view flags margin leakage instantly when % drops.
- Quarterly profit trend (Q1–Q4) shows seasonality — March, August and December peaks — useful for forecasting and inventory planning.
- Sales mix is Consumer-led, followed by Corporate, then Home Office — segment strategy should protect Consumer volume while growing Corporate margin.
- Expenses concentrate in Furniture and Technology; Office Supplies is the smallest bucket — cost reviews should start with the top two.

</details>

### 2. 📈 Sales Analytics Dashboard — 🔄 Planned
Sales trends, target vs actuals, regional and category performance, top products/customers.

### 3. 🧑‍💼 Executive Management Dashboard — 🔄 Planned
One-page leadership view: revenue, profit, cash, headcount and operational KPIs with RAG status.

### 4. ⚙️ Operations Performance Dashboard — 🔄 Planned
Throughput, SLA, efficiency and cost-per-unit tracking with exception alerts.

### 5. 💸 Order-to-Cash Dashboard — 🔄 Planned
Receivables ageing (0–30/31–60/61–90/90+), collections efficiency, DSO and overdue customers.

### 6. 👥 HR Analytics Dashboard — 🔄 Planned
Headcount, attrition, hiring funnel and cost-per-hire.

---

## 💡 Key Insights

What these dashboards are designed to reveal:

1. **Margin health** — profit % vs target shows whether growth is profitable growth.
2. **Seasonality** — monthly/quarterly trends drive forecast and staffing decisions.
3. **Mix effects** — segment/category split explains *why* totals move.
4. **Cost concentration** — Pareto view focuses cost action where it matters.
5. **Working capital risk** — ageing buckets flag cash stuck in receivables.

---

## 🧮 DAX Measures

Full library: **[DAX/measures.md](DAX/measures.md)**

```dax
Revenue = SUM ( Sales[Amount] )

Gross Profit = [Revenue] - [Total COGS]

Gross Profit % = DIVIDE ( [Gross Profit], [Revenue] )

Revenue vs Target % =
DIVIDE ( [Revenue] - [Revenue Target], [Revenue Target] )

Revenue MTD =
CALCULATE ( [Revenue], DATESMTD ( 'Date'[Date] ) )

Revenue YoY % =
VAR CurrentYear = [Revenue]
VAR PriorYear =
    CALCULATE ( [Revenue], SAMEPERIODLASTYEAR ( 'Date'[Date] ) )
RETURN
    DIVIDE ( CurrentYear - PriorYear, PriorYear )
```

**Also in this repo:** [SQL finance MIS queries](SQL/finance-mis-queries.sql) · [Python sales analysis](Python/sales-analysis.py) · [Architecture](Documentation/architecture.md)

---

## 🗺️ Roadmap

- [x] CFO Analytics dashboard + insights
- [x] SQL and Python sample projects
- [ ] Sales Analytics dashboard with screenshots & PBIX
- [ ] Order-to-Cash ageing dashboard
- [ ] Executive one-page dashboard
- [ ] Publish dashboard screenshots for every project

---

## 📬 Contact

- **LinkedIn:** https://www.linkedin.com/in/novel-j-a63072a0/
- **GitHub:** https://github.com/jnovel56-cpu
- **Location:** Bengaluru, India
- **Open to:** Senior Data Analyst / BI Analyst roles in top companies

<div align="center"><i>Turning finance data into decisions — one dashboard at a time.</i></div>
