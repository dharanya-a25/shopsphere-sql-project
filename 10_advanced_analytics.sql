-- 10 ADVANCED ANALYTICS

-- Q10.1 Market basket: top product pairs bought together (self join)
SELECT a.name AS product_a, b.name AS product_b, COUNT(*) AS together
FROM order_items x
JOIN order_items y ON y.order_id = x.order_id AND x.product_id < y.product_id
JOIN products a ON a.product_id = x.product_id
JOIN products b ON b.product_id = y.product_id
GROUP BY x.product_id, y.product_id ORDER BY together DESC LIMIT 15;

-- Q10.2 Lift for pairs: P(A and B) / (P(A) * P(B))
WITH n AS (SELECT COUNT(DISTINCT order_id) AS total FROM order_items),
sup AS (SELECT product_id, COUNT(DISTINCT order_id) AS c FROM order_items GROUP BY 1),
pairs AS (
  SELECT x.product_id AS a, y.product_id AS b, COUNT(*) AS c
  FROM order_items x JOIN order_items y ON y.order_id = x.order_id AND x.product_id < y.product_id
  GROUP BY 1, 2 HAVING COUNT(*) >= 8)
SELECT pa.name AS product_a, pb.name AS product_b, p.c AS together,
       ROUND(1.0 * p.c * n.total / (sa.c * sb.c), 2) AS lift
FROM pairs p, n
JOIN sup sa ON sa.product_id = p.a JOIN sup sb ON sb.product_id = p.b
JOIN products pa ON pa.product_id = p.a JOIN products pb ON pb.product_id = p.b
ORDER BY lift DESC LIMIT 10;

-- Q10.3 ABC classification of products (A = top 80% revenue, B = next 15%, C = last 5%)
WITH r AS (
  SELECT product_name, revenue, SUM(revenue) OVER (ORDER BY revenue DESC) * 1.0 / SUM(revenue) OVER () AS cum
  FROM v_product_performance WHERE revenue > 0)
SELECT CASE WHEN cum <= 0.80 THEN 'A' WHEN cum <= 0.95 THEN 'B' ELSE 'C' END AS abc_class,
       COUNT(*) AS products, ROUND(SUM(revenue),0) AS revenue
FROM r GROUP BY 1 ORDER BY 1;

-- Q10.4 Year-over-year revenue by month
WITH m AS (SELECT CAST(substr(month,1,4) AS INT) AS y, substr(month,6,2) AS mm, revenue FROM v_monthly_revenue)
SELECT cur.mm AS month, cur.y AS year, cur.revenue,
       prev.revenue AS prev_year_revenue,
       ROUND(100.0 * (cur.revenue - prev.revenue) / prev.revenue, 1) AS yoy_pct
FROM m cur LEFT JOIN m prev ON prev.y = cur.y - 1 AND prev.mm = cur.mm
WHERE cur.y = 2025 ORDER BY cur.mm;

-- Q10.5 Daily revenue anomalies: |z-score| > 3 over a trailing 30-day window
WITH daily AS (SELECT order_date AS d, SUM(total_amount) AS rev FROM v_valid_orders GROUP BY 1),
stats AS (
  SELECT d, rev,
         AVG(rev) OVER w AS mu,
         AVG(rev * rev) OVER w - AVG(rev) OVER w * AVG(rev) OVER w AS var
  FROM daily WINDOW w AS (ORDER BY d ROWS BETWEEN 30 PRECEDING AND 1 PRECEDING)
)
SELECT d, ROUND(rev,2) AS revenue, ROUND(mu,2) AS trailing_avg,
       ROUND((rev - mu) / SQRT(var), 2) AS z_score
FROM stats WHERE var > 0 AND ABS((rev - mu) / SQRT(var)) > 3 ORDER BY ABS((rev - mu)/SQRT(var)) DESC LIMIT 15;

-- Q10.6 Delivery SLA by carrier (% delivered within 4 days of order)
SELECT sh.carrier, COUNT(*) AS delivered,
       ROUND(AVG(julianday(sh.delivered_at) - julianday(o.order_date)), 2) AS avg_days,
       ROUND(100.0 * SUM(julianday(sh.delivered_at) - julianday(o.order_date) <= 4) / COUNT(*), 1) AS within_4d_pct
FROM shipments sh JOIN orders o USING (order_id) WHERE sh.delivered_at IS NOT NULL
GROUP BY sh.carrier ORDER BY within_4d_pct DESC;

-- Q10.7 Does review rating relate to return rate? (rating bucket vs. return share)
SELECT CASE WHEN pr.avg_rating >= 4.3 THEN '4.3+' WHEN pr.avg_rating >= 3.9 THEN '3.9-4.3' ELSE '<3.9' END AS rating_band,
       COUNT(*) AS products, ROUND(AVG(ret.return_rate),2) AS avg_return_rate_pct
FROM v_product_performance pr
JOIN (SELECT product_id, 100.0 * SUM(status='returned') / COUNT(*) AS return_rate
      FROM v_order_lines GROUP BY 1) ret USING (product_id)
WHERE pr.avg_rating IS NOT NULL GROUP BY 1 ORDER BY 1;

-- Q10.8 Customer lifetime value by channel and country (ranked)
SELECT acquisition_channel, country, COUNT(*) AS customers, ROUND(AVG(lifetime_value),2) AS avg_ltv,
       RANK() OVER (PARTITION BY country ORDER BY AVG(lifetime_value) DESC) AS channel_rank_in_country
FROM v_customer_ltv WHERE orders > 0 GROUP BY 1, 2 ORDER BY country, channel_rank_in_country;

-- Q10.9 Seasonality index: avg revenue per calendar month / overall monthly avg
WITH m AS (SELECT substr(month,6,2) AS mm, revenue FROM v_monthly_revenue WHERE month < '2026-10')
SELECT mm AS month, ROUND(AVG(revenue),0) AS avg_revenue,
       ROUND(AVG(revenue) / (SELECT AVG(revenue) FROM m), 2) AS seasonality_index
FROM m GROUP BY mm ORDER BY mm;

-- Q10.10 Promo uplift: orders per day during each promo window vs the 14 days before it
SELECT pr.code, pr.discount_pct,
       ROUND(1.0 * (SELECT COUNT(*) FROM orders o WHERE o.order_date BETWEEN pr.start_date AND pr.end_date)
             / (julianday(pr.end_date) - julianday(pr.start_date) + 1), 1) AS orders_per_day_during,
       ROUND(1.0 * (SELECT COUNT(*) FROM orders o WHERE o.order_date >= date(pr.start_date,'-14 days') AND o.order_date < pr.start_date) / 14, 1) AS orders_per_day_before
FROM promotions pr WHERE pr.code <> 'WELCOME10' AND pr.end_date < '2026-10-01';
