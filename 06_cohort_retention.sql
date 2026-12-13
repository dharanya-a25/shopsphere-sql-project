-- 06 COHORT RETENTION (signup-month cohorts, monthly activity)

-- Q6.1 Cohort sizes
SELECT strftime('%Y-%m', signup_date) AS cohort, COUNT(*) AS customers
FROM customers GROUP BY 1 ORDER BY 1 LIMIT 12;

-- Q6.2 Retention matrix (long format): % of cohort active N months after signup
WITH cohort AS (
  SELECT customer_id, strftime('%Y-%m', signup_date) AS cohort_month,
         CAST(strftime('%Y', signup_date) AS INT) * 12 + CAST(strftime('%m', signup_date) AS INT) AS cm
  FROM customers
), activity AS (
  SELECT DISTINCT customer_id,
         CAST(strftime('%Y', order_date) AS INT) * 12 + CAST(strftime('%m', order_date) AS INT) AS am
  FROM v_valid_orders
), sizes AS (SELECT cohort_month, COUNT(*) AS size FROM cohort GROUP BY 1),
retained AS (
  SELECT c.cohort_month, a.am - c.cm AS month_index, COUNT(DISTINCT c.customer_id) AS active
  FROM cohort c JOIN activity a ON a.customer_id = c.customer_id AND a.am >= c.cm
  GROUP BY 1, 2
)
SELECT r.cohort_month, s.size, r.month_index, r.active,
       ROUND(100.0 * r.active / s.size, 1) AS retention_pct
FROM retained r JOIN sizes s USING (cohort_month)
WHERE r.cohort_month BETWEEN '2024-01' AND '2024-03' AND r.month_index <= 6
ORDER BY r.cohort_month, r.month_index;

-- Q6.3 Pivoted retention for 2024 cohorts (M0..M6)
WITH cohort AS (
  SELECT customer_id, strftime('%Y-%m', signup_date) AS cohort_month,
         CAST(strftime('%Y', signup_date) AS INT) * 12 + CAST(strftime('%m', signup_date) AS INT) AS cm
  FROM customers WHERE signup_date BETWEEN '2024-01-01' AND '2024-12-31'
), act AS (
  SELECT DISTINCT customer_id,
         CAST(strftime('%Y', order_date) AS INT) * 12 + CAST(strftime('%m', order_date) AS INT) AS am
  FROM v_valid_orders
), j AS (
  SELECT c.cohort_month, c.customer_id, a.am - c.cm AS idx FROM cohort c JOIN act a USING (customer_id) WHERE a.am >= c.cm
)
SELECT cohort_month,
       COUNT(DISTINCT CASE WHEN idx = 0 THEN customer_id END) AS m0,
       COUNT(DISTINCT CASE WHEN idx = 1 THEN customer_id END) AS m1,
       COUNT(DISTINCT CASE WHEN idx = 2 THEN customer_id END) AS m2,
       COUNT(DISTINCT CASE WHEN idx = 3 THEN customer_id END) AS m3,
       COUNT(DISTINCT CASE WHEN idx = 6 THEN customer_id END) AS m6
FROM j GROUP BY cohort_month ORDER BY cohort_month;

-- Q6.4 Time from signup to first order
SELECT CASE WHEN d <= 7 THEN '0-7d' WHEN d <= 30 THEN '8-30d' WHEN d <= 90 THEN '31-90d' ELSE '90d+' END AS bucket,
       COUNT(*) AS customers
FROM (SELECT c.customer_id, CAST(julianday(MIN(o.order_date)) - julianday(c.signup_date) AS INT) AS d
      FROM customers c JOIN v_valid_orders o USING (customer_id) GROUP BY c.customer_id)
GROUP BY 1 ORDER BY MIN(d);

-- Q6.5 Repeat purchase rate by acquisition channel
SELECT acquisition_channel, COUNT(*) AS buyers,
       SUM(orders >= 2) AS repeat_buyers,
       ROUND(100.0 * SUM(orders >= 2) / COUNT(*), 1) AS repeat_rate_pct
FROM v_customer_ltv WHERE orders > 0 GROUP BY 1 ORDER BY repeat_rate_pct DESC;
