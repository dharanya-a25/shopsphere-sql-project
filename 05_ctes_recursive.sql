-- 05 CTEs & RECURSIVE QUERIES

-- Q5.1 Multi-step CTE: customers whose spend is above their channel's average
WITH spend AS (
  SELECT customer_id, acquisition_channel, lifetime_value FROM v_customer_ltv WHERE orders > 0
), channel_avg AS (
  SELECT acquisition_channel, AVG(lifetime_value) AS avg_ltv FROM spend GROUP BY 1
)
SELECT s.customer_id, s.acquisition_channel, s.lifetime_value, ROUND(a.avg_ltv,2) AS channel_avg
FROM spend s JOIN channel_avg a USING (acquisition_channel)
WHERE s.lifetime_value > 2 * a.avg_ltv ORDER BY s.lifetime_value DESC LIMIT 15;

-- Q5.2 Recursive: category hierarchy with full path
WITH RECURSIVE tree(category_id, name, depth, path) AS (
  SELECT category_id, name, 0, name FROM categories WHERE parent_category_id IS NULL
  UNION ALL
  SELECT c.category_id, c.name, t.depth + 1, t.path || ' > ' || c.name
  FROM categories c JOIN tree t ON c.parent_category_id = t.category_id
)
SELECT depth, path FROM tree ORDER BY path;

-- Q5.3 Recursive: generate a calendar and find days with zero orders in Q1 2023
WITH RECURSIVE days(d) AS (
  SELECT '2023-01-01' UNION ALL SELECT date(d, '+1 day') FROM days WHERE d < '2023-03-31'
)
SELECT d AS day_without_orders FROM days
WHERE d NOT IN (SELECT DISTINCT order_date FROM orders);

-- Q5.4 Revenue by category roll-up to PARENT category (recursive + join)
WITH RECURSIVE ancestry(leaf_id, ancestor_id, ancestor_name) AS (
  SELECT category_id, category_id, name FROM categories
  UNION ALL
  SELECT a.leaf_id, c.category_id, c.name
  FROM ancestry a JOIN categories c ON c.category_id = (SELECT parent_category_id FROM categories WHERE category_id = a.ancestor_id)
)
SELECT a.ancestor_name AS category, ROUND(SUM(l.line_revenue),2) AS revenue
FROM v_order_lines l
JOIN products p ON p.product_id = l.product_id
JOIN ancestry a ON a.leaf_id = p.category_id
WHERE l.status IN ('shipped','delivered')
GROUP BY a.ancestor_name ORDER BY revenue DESC;

-- Q5.5 Gaps and islands: longest streak of consecutive months with an order, per customer
WITH months AS (
  SELECT DISTINCT customer_id, CAST(strftime('%Y', order_date) AS INT) * 12 + CAST(strftime('%m', order_date) AS INT) AS m
  FROM v_valid_orders
), grp AS (
  SELECT customer_id, m, m - ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY m) AS island FROM months
)
SELECT customer_id, COUNT(*) AS streak_months
FROM grp GROUP BY customer_id, island ORDER BY streak_months DESC, customer_id LIMIT 10;

-- Q5.6 Reusable CTE chain: revenue, then rank, then cumulative Pareto
WITH prod AS (
  SELECT product_id, product_name, revenue FROM v_product_performance WHERE revenue > 0
), ranked AS (
  SELECT *, SUM(revenue) OVER (ORDER BY revenue DESC) AS running, SUM(revenue) OVER () AS total FROM prod
)
SELECT product_name, revenue, ROUND(100.0 * running / total, 1) AS cum_pct FROM ranked ORDER BY revenue DESC LIMIT 15;

-- Q5.7 Customers with orders in every year of the dataset
WITH yrs AS (SELECT COUNT(DISTINCT strftime('%Y', order_date)) AS n FROM orders),
per AS (SELECT customer_id, COUNT(DISTINCT strftime('%Y', order_date)) AS y FROM v_valid_orders GROUP BY 1)
SELECT customer_id FROM per, yrs WHERE per.y = yrs.n LIMIT 20;
