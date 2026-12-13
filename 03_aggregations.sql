-- 03 AGGREGATIONS & GROUPING

-- Q3.1 Headline KPIs
SELECT COUNT(*) AS orders, ROUND(SUM(total_amount),2) AS revenue,
       ROUND(AVG(total_amount),2) AS aov, COUNT(DISTINCT customer_id) AS buyers
FROM v_valid_orders;

-- Q3.2 Monthly revenue
SELECT * FROM v_monthly_revenue ORDER BY month;

-- Q3.3 Revenue and profit by category (leaf level)
SELECT c.name AS category, SUM(l.quantity) AS units,
       ROUND(SUM(l.line_revenue),2) AS revenue,
       ROUND(SUM(l.line_revenue - l.line_cost),2) AS gross_profit,
       ROUND(100.0 * SUM(l.line_revenue - l.line_cost) / SUM(l.line_revenue), 1) AS margin_pct
FROM v_order_lines l
JOIN products p ON p.product_id = l.product_id
JOIN categories c ON c.category_id = p.category_id
WHERE l.status IN ('shipped','delivered')
GROUP BY c.name ORDER BY revenue DESC;

-- Q3.4 Revenue by acquisition channel and customer count
SELECT c.acquisition_channel, COUNT(DISTINCT c.customer_id) AS customers,
       ROUND(SUM(o.total_amount),2) AS revenue,
       ROUND(SUM(o.total_amount) / COUNT(DISTINCT c.customer_id), 2) AS revenue_per_customer
FROM customers c JOIN v_valid_orders o ON o.customer_id = c.customer_id
GROUP BY c.acquisition_channel ORDER BY revenue DESC;

-- Q3.5 Cities with more than 100 orders (HAVING)
SELECT c.country, c.city, COUNT(*) AS orders
FROM orders o JOIN customers c ON c.customer_id = o.customer_id
GROUP BY c.country, c.city HAVING COUNT(*) > 100 ORDER BY orders DESC;

-- Q3.6 Pivot: orders per year by status (conditional aggregation)
SELECT strftime('%Y', order_date) AS year,
       SUM(status='delivered') AS delivered, SUM(status='cancelled') AS cancelled,
       SUM(status='returned')  AS returned,  SUM(status IN ('pending','shipped')) AS in_flight,
       COUNT(*) AS total
FROM orders GROUP BY 1 ORDER BY 1;

-- Q3.7 Return and cancellation rates by month
SELECT strftime('%Y-%m', order_date) AS month,
       ROUND(100.0 * SUM(status='returned')  / COUNT(*), 2) AS return_rate_pct,
       ROUND(100.0 * SUM(status='cancelled') / COUNT(*), 2) AS cancel_rate_pct
FROM orders GROUP BY 1 ORDER BY 1;

-- Q3.8 Subtotals with a ROLLUP-style UNION ALL (SQLite has no ROLLUP)
SELECT year, country, revenue FROM (
  SELECT strftime('%Y', o.order_date) AS year, c.country AS country, ROUND(SUM(o.total_amount),2) AS revenue, 0 AS lvl
  FROM v_valid_orders o JOIN customers c USING (customer_id) GROUP BY 1, 2
  UNION ALL
  SELECT strftime('%Y', o.order_date), 'ALL COUNTRIES', ROUND(SUM(o.total_amount),2), 1
  FROM v_valid_orders o GROUP BY 1
  UNION ALL
  SELECT 'ALL YEARS', 'ALL COUNTRIES', ROUND(SUM(total_amount),2), 2 FROM v_valid_orders
) ORDER BY year, lvl, country;

-- Q3.9 Payment method share
SELECT method, COUNT(*) AS payments,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS pct
FROM payments WHERE status = 'PAID' GROUP BY method ORDER BY payments DESC;

-- Q3.10 Basket size distribution
SELECT items_in_order, COUNT(*) AS orders FROM (
  SELECT order_id, COUNT(*) AS items_in_order FROM order_items GROUP BY order_id
) GROUP BY items_in_order ORDER BY items_in_order;

-- Q3.11 Average rating and review count by category
SELECT c.name AS category, COUNT(r.review_id) AS reviews, ROUND(AVG(r.rating),2) AS avg_rating
FROM reviews r JOIN products p USING (product_id) JOIN categories c ON c.category_id = p.category_id
GROUP BY c.name ORDER BY avg_rating DESC;

-- Q3.12 Promo effectiveness: AOV with vs without promo
SELECT CASE WHEN promo_id IS NULL THEN 'no promo' ELSE 'promo' END AS bucket,
       COUNT(*) AS orders, ROUND(AVG(total_amount),2) AS aov
FROM v_valid_orders GROUP BY 1;
