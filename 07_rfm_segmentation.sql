-- 07 RFM SEGMENTATION (Recency, Frequency, Monetary)
-- Reference date = day after the last order in the data

-- Q7.1 RFM scores 1..5 per customer
WITH ref AS (SELECT date(MAX(order_date), '+1 day') AS d FROM orders),
base AS (
  SELECT o.customer_id,
         CAST(julianday((SELECT d FROM ref)) - julianday(MAX(o.order_date)) AS INT) AS recency_days,
         COUNT(*) AS frequency, ROUND(SUM(o.total_amount),2) AS monetary
  FROM v_valid_orders o GROUP BY o.customer_id
), scored AS (
  SELECT *, 6 - NTILE(5) OVER (ORDER BY recency_days) AS r,
            NTILE(5) OVER (ORDER BY frequency, monetary) AS f,
            NTILE(5) OVER (ORDER BY monetary) AS m
  FROM base
)
SELECT customer_id, recency_days, frequency, monetary, r, f, m FROM scored ORDER BY monetary DESC LIMIT 15;

-- Q7.2 Segment labels and their business value
WITH ref AS (SELECT date(MAX(order_date), '+1 day') AS d FROM orders),
base AS (
  SELECT o.customer_id,
         CAST(julianday((SELECT d FROM ref)) - julianday(MAX(o.order_date)) AS INT) AS recency_days,
         COUNT(*) AS frequency, SUM(o.total_amount) AS monetary
  FROM v_valid_orders o GROUP BY o.customer_id
), scored AS (
  SELECT *, 6 - NTILE(5) OVER (ORDER BY recency_days) AS r,
            NTILE(5) OVER (ORDER BY frequency, monetary) AS f,
            NTILE(5) OVER (ORDER BY monetary) AS m
  FROM base
), seg AS (
  SELECT *, CASE
      WHEN r >= 4 AND f >= 4 THEN 'Champions'
      WHEN r >= 3 AND f >= 3 THEN 'Loyal'
      WHEN r >= 4 AND f <= 2 THEN 'New / Promising'
      WHEN r <= 2 AND f >= 4 THEN 'At Risk (high value)'
      WHEN r <= 2 AND f <= 2 THEN 'Hibernating'
      ELSE 'Needs Attention' END AS segment
  FROM scored
)
SELECT segment, COUNT(*) AS customers, ROUND(AVG(recency_days),0) AS avg_recency,
       ROUND(AVG(frequency),1) AS avg_orders, ROUND(SUM(monetary),0) AS revenue,
       ROUND(100.0 * SUM(monetary) / SUM(SUM(monetary)) OVER (), 1) AS revenue_pct
FROM seg GROUP BY segment ORDER BY revenue DESC;

-- Q7.3 Customers inactive for 180+ days who were previously high spenders (win-back list)
SELECT customer_id, customer_name, orders, lifetime_value, last_order
FROM v_customer_ltv
WHERE orders >= 3 AND julianday((SELECT MAX(order_date) FROM orders)) - julianday(last_order) > 180
ORDER BY lifetime_value DESC LIMIT 20;

-- Q7.4 Pareto: what share of revenue do the top 20% of customers drive?
WITH ranked AS (
  SELECT customer_id, lifetime_value,
         ROW_NUMBER() OVER (ORDER BY lifetime_value DESC) AS rn, COUNT(*) OVER () AS n
  FROM v_customer_ltv WHERE orders > 0)
SELECT ROUND(100.0 * SUM(CASE WHEN rn <= 0.2 * n THEN lifetime_value END) / SUM(lifetime_value), 1) AS top20_revenue_share_pct
FROM ranked;
