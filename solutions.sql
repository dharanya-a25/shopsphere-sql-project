-- Solutions (SQLite). Each starts with -- Sx

-- S1
SELECT p.name, c.name AS category, p.list_price FROM products p JOIN categories c USING (category_id)
WHERE p.is_active = 1 ORDER BY p.list_price DESC LIMIT 10;

-- S2
SELECT acquisition_channel, COUNT(*) AS customers FROM customers GROUP BY 1 ORDER BY 2 DESC;

-- S3
SELECT order_id, order_date, total_amount FROM orders WHERE total_amount > 500 AND order_date LIKE '2025-%' ORDER BY total_amount DESC;

-- S4
SELECT p.name, COUNT(*) AS reviews, ROUND(AVG(r.rating),2) AS avg_rating
FROM reviews r JOIN products p USING (product_id) GROUP BY p.product_id HAVING COUNT(*) >= 10 ORDER BY avg_rating DESC;

-- S5
SELECT c.country, COUNT(*) AS customers, COUNT(DISTINCT o.customer_id) AS buyers,
       ROUND(100.0 * COUNT(DISTINCT o.customer_id) / COUNT(DISTINCT c.customer_id), 1) AS buyer_pct
FROM customers c LEFT JOIN v_valid_orders o USING (customer_id) GROUP BY c.country;

-- S6
SELECT DISTINCT customer_id FROM orders WHERE order_date LIKE '2024-%'
EXCEPT
SELECT DISTINCT customer_id FROM orders WHERE order_date LIKE '2025-%';

-- S7
SELECT category, product_name, revenue FROM (
  SELECT category, product_name, revenue, RANK() OVER (PARTITION BY category ORDER BY revenue DESC) AS rk
  FROM v_product_performance) WHERE rk = 1;

-- S8
SELECT sh.carrier, ROUND(AVG(julianday(sh.delivered_at) - julianday(o.order_date)), 2) AS avg_days
FROM shipments sh JOIN orders o USING (order_id) WHERE sh.delivered_at IS NOT NULL GROUP BY 1 ORDER BY 2;

-- S9
SELECT pr.code, ROUND(SUM(o.total_amount),2) AS revenue,
       ROUND(100.0 * SUM(o.total_amount) / (SELECT SUM(total_amount) FROM v_valid_orders), 2) AS pct_of_total
FROM v_valid_orders o JOIN promotions pr USING (promo_id) GROUP BY pr.promo_id ORDER BY revenue DESC LIMIT 1;

-- S10
SELECT customer_id, order_id, order_date FROM (
  SELECT customer_id, order_id, order_date, status,
         ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date, order_id) AS rn FROM orders)
WHERE rn = 1 AND status = 'cancelled';

-- S11
SELECT month, revenue FROM (
  SELECT month, revenue, RANK() OVER (PARTITION BY substr(month,1,4) ORDER BY revenue DESC) AS rk FROM v_monthly_revenue)
WHERE rk = 1 ORDER BY month;

-- S12
SELECT customer_id, ROUND(AVG(gap), 1) AS avg_gap_days, COUNT(*) + 1 AS orders FROM (
  SELECT customer_id, julianday(order_date) - julianday(LAG(order_date) OVER (PARTITION BY customer_id ORDER BY order_date, order_id)) AS gap
  FROM v_valid_orders) WHERE gap IS NOT NULL GROUP BY customer_id HAVING COUNT(*) >= 2 ORDER BY avg_gap_days LIMIT 20;

-- S13
WITH good AS (SELECT product_id FROM reviews GROUP BY 1 HAVING AVG(rating) >= 4.0)
SELECT a.name, b.name, COUNT(*) AS together
FROM order_items x JOIN order_items y ON y.order_id = x.order_id AND x.product_id < y.product_id
JOIN good ga ON ga.product_id = x.product_id JOIN good gb ON gb.product_id = y.product_id
JOIN products a ON a.product_id = x.product_id JOIN products b ON b.product_id = y.product_id
GROUP BY x.product_id, y.product_id ORDER BY together DESC LIMIT 5;

-- S14
WITH m AS (
  SELECT c.name AS category, strftime('%Y-%m', l.order_date) AS month, SUM(l.line_revenue) AS rev
  FROM v_order_lines l JOIN products p USING (product_id) JOIN categories c ON c.category_id = p.category_id
  WHERE l.status IN ('shipped','delivered') GROUP BY 1, 2)
SELECT category, month, ROUND(rev,2) AS revenue,
       ROUND(SUM(rev) OVER (PARTITION BY category ORDER BY month ROWS BETWEEN 5 PRECEDING AND CURRENT ROW), 2) AS rolling_6m
FROM m ORDER BY category, month LIMIT 40;

-- S15
WITH x AS (
  SELECT customer_id, order_id, total_amount,
         AVG(total_amount) OVER (PARTITION BY customer_id) AS avg_amt,
         ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date DESC, order_id DESC) AS rn
  FROM v_valid_orders)
SELECT customer_id, order_id, total_amount, ROUND(avg_amt,2) AS avg_amt FROM x WHERE rn = 1 AND total_amount > 1.25 * avg_amt;

-- S16
SELECT customer_id, customer_name, orders, last_order FROM v_customer_ltv
WHERE orders >= 4 AND julianday((SELECT MAX(order_date) FROM orders)) - julianday(last_order) > 120 ORDER BY orders DESC;

-- S17
WITH f AS (SELECT customer_id, MIN(order_date) AS first_date FROM v_valid_orders GROUP BY 1),
fm AS (SELECT customer_id, strftime('%Y-%m', first_date) AS fmonth, first_date FROM f)
SELECT fm.fmonth, COUNT(*) AS customers,
       SUM(EXISTS (SELECT 1 FROM v_valid_orders o WHERE o.customer_id = fm.customer_id
                   AND strftime('%Y-%m', o.order_date) = strftime('%Y-%m', fm.first_date, '+1 month'))) AS retained_m1
FROM fm GROUP BY fm.fmonth ORDER BY fm.fmonth LIMIT 12;

-- S18
WITH d AS (SELECT DISTINCT product_id, order_date AS d FROM v_order_lines WHERE status IN ('shipped','delivered')),
g AS (SELECT product_id, d, julianday(d) - ROW_NUMBER() OVER (PARTITION BY product_id ORDER BY d) AS grp FROM d)
SELECT product_id, MAX(streak) AS longest_streak FROM (SELECT product_id, grp, COUNT(*) AS streak FROM g GROUP BY product_id, grp)
GROUP BY product_id ORDER BY longest_streak DESC LIMIT 10;

-- S19
WITH s AS (SELECT strftime('%Y-%m', order_date) AS m, AVG(total_amount) AS mu,
           AVG(total_amount * total_amount) - AVG(total_amount) * AVG(total_amount) AS var FROM v_valid_orders GROUP BY 1)
SELECT o.order_id, o.order_date, o.total_amount, ROUND((o.total_amount - s.mu) / SQRT(s.var), 2) AS z
FROM v_valid_orders o JOIN s ON s.m = strftime('%Y-%m', o.order_date)
WHERE ABS(o.total_amount - s.mu) > 3 * SQRT(s.var) ORDER BY ABS(z) DESC LIMIT 20;

-- S20 (run these separately)
-- EXPLAIN QUERY PLAN SELECT s.device, COUNT(DISTINCT s.session_id) FROM web_sessions s JOIN web_events e USING (session_id) WHERE e.event_type='purchase' GROUP BY s.device;
-- CREATE INDEX idx_events_type_session ON web_events(event_type, session_id);
-- EXPLAIN QUERY PLAN <same query>;
SELECT 1;
