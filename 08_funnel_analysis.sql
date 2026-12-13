-- 08 WEB FUNNEL ANALYSIS: view -> add_to_cart -> checkout -> purchase

-- Q8.1 Overall funnel with step and cumulative conversion
WITH steps AS (
  SELECT event_type, COUNT(DISTINCT session_id) AS sessions FROM web_events GROUP BY 1
)
SELECT event_type, sessions,
       ROUND(100.0 * sessions / FIRST_VALUE(sessions) OVER (ORDER BY CASE event_type WHEN 'view' THEN 1 WHEN 'add_to_cart' THEN 2 WHEN 'checkout' THEN 3 ELSE 4 END), 1) AS pct_of_views,
       ROUND(100.0 * sessions / LAG(sessions) OVER (ORDER BY CASE event_type WHEN 'view' THEN 1 WHEN 'add_to_cart' THEN 2 WHEN 'checkout' THEN 3 ELSE 4 END), 1) AS step_conversion
FROM steps ORDER BY CASE event_type WHEN 'view' THEN 1 WHEN 'add_to_cart' THEN 2 WHEN 'checkout' THEN 3 ELSE 4 END;

-- Q8.2 Funnel by device (one row per device, one column per step)
SELECT s.device,
       COUNT(DISTINCT CASE WHEN e.event_type='view'        THEN s.session_id END) AS views,
       COUNT(DISTINCT CASE WHEN e.event_type='add_to_cart' THEN s.session_id END) AS carts,
       COUNT(DISTINCT CASE WHEN e.event_type='checkout'    THEN s.session_id END) AS checkouts,
       COUNT(DISTINCT CASE WHEN e.event_type='purchase'    THEN s.session_id END) AS purchases,
       ROUND(100.0 * COUNT(DISTINCT CASE WHEN e.event_type='purchase' THEN s.session_id END)
             / COUNT(DISTINCT s.session_id), 2) AS session_conversion_pct
FROM web_sessions s JOIN web_events e USING (session_id) GROUP BY s.device ORDER BY session_conversion_pct DESC;

-- Q8.3 Funnel by traffic source
SELECT s.traffic_source,
       COUNT(DISTINCT s.session_id) AS sessions,
       ROUND(100.0 * COUNT(DISTINCT CASE WHEN e.event_type='add_to_cart' THEN s.session_id END) / COUNT(DISTINCT s.session_id), 1) AS cart_rate,
       ROUND(100.0 * COUNT(DISTINCT CASE WHEN e.event_type='purchase' THEN s.session_id END) / COUNT(DISTINCT s.session_id), 2) AS purchase_rate
FROM web_sessions s LEFT JOIN web_events e USING (session_id) GROUP BY 1 ORDER BY purchase_rate DESC;

-- Q8.4 Cart abandonment: sessions that reached cart but never purchased, by month
SELECT strftime('%Y-%m', s.started_at) AS month,
       COUNT(*) AS cart_sessions,
       SUM(NOT EXISTS (SELECT 1 FROM web_events p WHERE p.session_id = s.session_id AND p.event_type='purchase')) AS abandoned,
       ROUND(100.0 * SUM(NOT EXISTS (SELECT 1 FROM web_events p WHERE p.session_id = s.session_id AND p.event_type='purchase')) / COUNT(*), 1) AS abandon_pct
FROM web_sessions s
WHERE EXISTS (SELECT 1 FROM web_events c WHERE c.session_id = s.session_id AND c.event_type='add_to_cart')
GROUP BY 1 ORDER BY 1 DESC LIMIT 12;

-- Q8.5 Median time from view to purchase (minutes) via window functions
WITH t AS (
  SELECT session_id,
         (julianday(MAX(CASE WHEN event_type='purchase' THEN event_ts END)) -
          julianday(MIN(CASE WHEN event_type='view'     THEN event_ts END))) * 1440 AS minutes
  FROM web_events GROUP BY session_id HAVING MAX(event_type='purchase') = 1
), r AS (SELECT minutes, ROW_NUMBER() OVER (ORDER BY minutes) AS rn, COUNT(*) OVER () AS n FROM t)
SELECT ROUND(AVG(minutes), 1) AS median_minutes FROM r WHERE rn IN ((n + 1) / 2, (n + 2) / 2);

-- Q8.6 Most-viewed products that rarely convert (candidates for page optimisation)
SELECT p.name,
       SUM(e.event_type='view') AS views, SUM(e.event_type='purchase') AS purchases,
       ROUND(100.0 * SUM(e.event_type='purchase') / SUM(e.event_type='view'), 2) AS view_to_buy_pct
FROM web_events e JOIN products p USING (product_id)
GROUP BY p.product_id HAVING views >= 200 ORDER BY view_to_buy_pct ASC LIMIT 10;

-- Q8.7 Hourly traffic profile
SELECT strftime('%H', started_at) AS hour, COUNT(*) AS sessions FROM web_sessions GROUP BY 1 ORDER BY 1;
