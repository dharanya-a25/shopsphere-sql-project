-- 01 BASIC SELECT: filtering, sorting, CASE, NULLs, dates

-- Q1.1 Ten most recent orders
SELECT order_id, customer_id, order_date, status, total_amount
FROM orders ORDER BY order_date DESC, order_id DESC LIMIT 10;

-- Q1.2 Indian customers who signed up via referral in 2025
SELECT customer_id, first_name, last_name, city, signup_date
FROM customers
WHERE country = 'India' AND acquisition_channel = 'referral' AND signup_date BETWEEN '2025-01-01' AND '2025-12-31'
ORDER BY signup_date;

-- Q1.3 Distinct cities per country
SELECT DISTINCT country, city FROM customers ORDER BY country, city;

-- Q1.4 Products priced between 100 and 300 whose name contains 'Pro'
SELECT sku, name, list_price FROM products
WHERE list_price BETWEEN 100 AND 300 AND name LIKE '%Pro%' ORDER BY list_price DESC;

-- Q1.5 Orders in specific statuses
SELECT order_id, status, total_amount FROM orders
WHERE status IN ('cancelled','returned') ORDER BY total_amount DESC LIMIT 20;

-- Q1.6 Price tier labels with CASE
SELECT name, list_price,
       CASE WHEN list_price < 25  THEN 'Budget'
            WHEN list_price < 150 THEN 'Mid'
            WHEN list_price < 600 THEN 'Premium'
            ELSE 'Luxury' END AS price_tier
FROM products ORDER BY list_price;

-- Q1.7 Orders that used a promo vs not (NULL handling)
SELECT order_id, COALESCE(CAST(promo_id AS TEXT), 'NO PROMO') AS promo, total_amount
FROM orders WHERE order_date >= '2026-01-01' LIMIT 25;

-- Q1.8 Customer age from birth_date
SELECT customer_id, first_name, birth_date,
       CAST((julianday('2026-12-13') - julianday(birth_date)) / 365.25 AS INTEGER) AS age
FROM customers ORDER BY age DESC LIMIT 10;

-- Q1.9 Orders placed on weekends (0 = Sunday in SQLite)
SELECT order_id, order_date, strftime('%w', order_date) AS dow
FROM orders WHERE strftime('%w', order_date) IN ('0','6') LIMIT 20;

-- Q1.10 Customers without a state value or inactive
SELECT customer_id, email, is_active FROM customers WHERE state IS NULL OR is_active = 0 LIMIT 20;

-- Q1.11 Paginated listing (page 3, 15 per page)
SELECT product_id, name, list_price FROM products ORDER BY product_id LIMIT 15 OFFSET 30;

-- Q1.12 Products created per year
SELECT strftime('%Y', created_at) AS year, COUNT(*) AS new_products FROM products GROUP BY 1 ORDER BY 1;
