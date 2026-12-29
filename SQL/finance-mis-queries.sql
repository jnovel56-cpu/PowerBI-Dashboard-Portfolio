-- Finance MIS reporting queries (sample)
-- Monthly revenue vs target by region
SELECT region, DATE_TRUNC('month', invoice_date) AS month,
       SUM(amount) AS revenue
FROM sales
GROUP BY region, month
ORDER BY month, region;

-- Receivables ageing buckets
SELECT customer,
  CASE WHEN CURRENT_DATE - due_date <= 30 THEN '0-30'
       WHEN CURRENT_DATE - due_date <= 60 THEN '31-60'
       WHEN CURRENT_DATE - due_date <= 90 THEN '61-90'
       ELSE '90+' END AS ageing_bucket,
  SUM(outstanding) AS amount
FROM receivables
GROUP BY customer, ageing_bucket;
