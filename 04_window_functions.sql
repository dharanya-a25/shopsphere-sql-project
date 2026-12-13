-- 04 WINDOW FUNCTIONS

-- Q4.1 Latest order per customer (ROW_NUMBER)
SELECT * FROM (
  SELECT customer_id, order_id, order_date, total_amount,
         ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date DESC, order_id DESC) AS rn
  FROM orders) WHERE rn = 1 LIMIT 20;

-- Q4.2 Top 3 products by revenue within each category (RANK)
SELECT * FROM (
  SELECT category, product_name, revenue,
         RANK() OVER (PARTITION BY category ORDER BY revenue DESC) AS rnk
  FROM v_product_performance) WHERE rnk <= 3 ORDER BY category, rnk;

-- Q4.3 Running total of revenue
SELECT month, revenue,
       ROUND(SUM(revenue) OVER (ORDER BY month), 2) AS cumulative_revenue
FROM v_monthly_revenue ORDER BY month;

-- Q4.4 3-month moving average
SELECT month, revenue,
       ROUND(AVG(revenue) OVER (ORDER BY month ROWS BETWEEN 2 PRECEDING AND CURRENT ROW), 2) AS ma_3m
FROM v_monthly_revenue ORDER BY month;

-- Q4.5 Month-over-month growth (LAG)
SELECT month, revenue,
       LAG(revenue) OVER (ORDER BY month) AS prev_revenue,
       ROUND(100.0 * (revenue - LAG(revenue) OVER (ORDER BY month)) / LAG(revenue) OVER (ORDER BY month), 1) AS mom_pct
FROM v_monthly_revenue ORDER BY month;

-- Q4.6 Customer deciles by lifetime value (NTILE)
SELECT decile, COUNT(*) AS customers, ROUND(SUM(lifetime_value),2) AS ltv,
       ROUND(100.0 * SUM(lifetime_value) / SUM(SUM(lifetime_value)) OVER (), 1) AS pct_of_total
FROM (SELECT customer_id, lifetime_value, NTILE(10) OVER (ORDER BY lifetime_value DESC) AS decile
      FROM v_customer_ltv WHERE orders > 0)
GROUP BY decile ORDER BY decile;

-- Q4.7 Days between consecutive orders per customer
SELECT customer_id, order_id, order_date,
       CAST(julianday(order_date) - julianday(LAG(order_date) OVER (PARTITION BY customer_id ORDER BY order_date, order_id)) AS INTEGER) AS days_since_prev
FROM orders ORDER BY customer_id, order_date LIMIT 25;

-- Q4.8 First and most recent product each customer bought (FIRST_VALUE / LAST_VALUE)
SELECT DISTINCT customer_id,
       FIRST_VALUE(product_id) OVER w AS first_product,
       LAST_VALUE(product_id)  OVER w AS last_product
FROM v_order_lines
WINDOW w AS (PARTITION BY customer_id ORDER BY order_date, order_item_id
             ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING)
LIMIT 15;

-- Q4.9 Each order as % of its customer's total spend
SELECT customer_id, order_id, total_amount,
       ROUND(100.0 * total_amount / SUM(total_amount) OVER (PARTITION BY customer_id), 1) AS pct_of_customer
FROM v_valid_orders ORDER BY customer_id LIMIT 20;

-- Q4.10 DENSE_RANK of suppliers by units sold
SELECT s.name AS supplier, SUM(l.quantity) AS units,
       DENSE_RANK() OVER (ORDER BY SUM(l.quantity) DESC) AS rnk
FROM v_order_lines l JOIN products p USING (product_id) JOIN suppliers s USING (supplier_id)
GROUP BY s.supplier_id;

-- Q4.11 Cumulative share of customers acquired per month
SELECT month, new_customers,
       SUM(new_customers) OVER (ORDER BY month) AS total_customers
FROM (SELECT strftime('%Y-%m', signup_date) AS month, COUNT(*) AS new_customers FROM customers GROUP BY 1)
ORDER BY month;

-- Q4.12 Price rank percentile within category
SELECT c.name AS category, p.name, p.list_price,
       ROUND(PERCENT_RANK() OVER (PARTITION BY p.category_id ORDER BY p.list_price), 2) AS price_percentile
FROM products p JOIN categories c USING (category_id) ORDER BY c.name, p.list_price LIMIT 30;
