-- Data cleaning & quality checks (sample)
-- 1) Duplicate detection
SELECT invoice_id, COUNT(*) FROM sales GROUP BY invoice_id HAVING COUNT(*)>1;
-- 2) Null / blank audit
SELECT COUNT(*) total,
 SUM(CASE WHEN customer IS NULL OR TRIM(customer)='' THEN 1 ELSE 0 END) missing_customer,
 SUM(CASE WHEN amount IS NULL THEN 1 ELSE 0 END) missing_amount,
 SUM(CASE WHEN invoice_date IS NULL THEN 1 ELSE 0 END) missing_date
FROM sales;
-- 3) Standardise text + trim, fix negative amounts flagged for review
UPDATE sales SET region=INITCAP(TRIM(region)), customer=TRIM(customer);
SELECT * FROM sales WHERE amount<0; -- returns/refunds: keep separate, never delete blindly
-- 4) Date sanity: future dates and out-of-period rows
SELECT * FROM sales WHERE invoice_date>CURRENT_DATE;
-- 5) Referential check: sales without customer master
SELECT s.* FROM sales s LEFT JOIN customers c USING(customer) WHERE c.customer IS NULL;
-- Rule: clean in staging, log rejects, reconcile totals before/after.
