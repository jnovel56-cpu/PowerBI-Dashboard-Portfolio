-- ============================================================
-- Advanced SQL for Finance MIS & Data Analysis (sample portfolio)
-- Dialect: PostgreSQL / standard SQL. Tables are illustrative.
-- ============================================================

-- 1) Month-over-month revenue growth with LAG()
WITH monthly AS (
  SELECT DATE_TRUNC('month', invoice_date) AS month,
         SUM(amount) AS revenue
  FROM sales GROUP BY 1
)
SELECT month, revenue,
       LAG(revenue) OVER (ORDER BY month) AS prev_month,
       ROUND(100.0*(revenue-LAG(revenue) OVER (ORDER BY month))
             / NULLIF(LAG(revenue) OVER (ORDER BY month),0),2) AS mom_growth_pct
FROM monthly ORDER BY month;

-- 2) Running total + 3-month moving average (window frames)
SELECT month, revenue,
       SUM(revenue) OVER (ORDER BY month) AS cumulative_revenue,
       AVG(revenue) OVER (ORDER BY month ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS rolling_3m_avg
FROM (SELECT DATE_TRUNC('month',invoice_date) month, SUM(amount) revenue
      FROM sales GROUP BY 1) m ORDER BY month;

-- 3) Top 5 customers per region (ROW_NUMBER + PARTITION)
WITH ranked AS (
  SELECT region, customer, SUM(amount) revenue,
         ROW_NUMBER() OVER (PARTITION BY region ORDER BY SUM(amount) DESC) rn
  FROM sales GROUP BY region, customer
)
SELECT * FROM ranked WHERE rn<=5 ORDER BY region, rn;

-- 4) Customer cohort retention: first purchase month vs repeat months
WITH first_buy AS (
  SELECT customer, DATE_TRUNC('month',MIN(invoice_date)) cohort_month
  FROM sales GROUP BY customer
), activity AS (
  SELECT f.cohort_month,
         DATE_TRUNC('month',s.invoice_date) active_month,
         COUNT(DISTINCT s.customer) customers
  FROM sales s JOIN first_buy f USING(customer) GROUP BY 1,2
)
SELECT cohort_month, active_month, customers,
       DATEDIFF(month, cohort_month, active_month) AS months_since_first
FROM activity ORDER BY 1,2;

-- 5) Pareto / ABC analysis: which customers drive 80% revenue?
WITH cust AS (SELECT customer, SUM(amount) revenue FROM sales GROUP BY customer),
     ranked AS (SELECT *, SUM(revenue) OVER (ORDER BY revenue DESC) cum,
                       SUM(revenue) OVER () total FROM cust)
SELECT customer, revenue, ROUND(100.0*cum/total,1) cum_pct,
       CASE WHEN cum/total<=0.8 THEN 'A' WHEN cum/total<=0.95 THEN 'B' ELSE 'C' END abc_class
FROM ranked ORDER BY revenue DESC;

-- 6) Receivables ageing + DSO inputs
SELECT customer, SUM(outstanding) outstanding,
       SUM(CASE WHEN CURRENT_DATE-due_date>90 THEN outstanding ELSE 0 END) overdue_90plus,
       MAX(CURRENT_DATE-due_date) max_days_overdue
FROM receivables GROUP BY customer
HAVING SUM(outstanding)>0 ORDER BY overdue_90plus DESC;

-- Insight: window functions replace slow self-joins for growth,
-- ranking and cumulative KPIs; cohorts show whether growth is
-- new-customer driven or retention driven.
