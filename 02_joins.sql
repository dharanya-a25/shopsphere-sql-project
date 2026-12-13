-- 02 JOINS

-- Q2.1 Orders with customer name
SELECT o.order_id, c.first_name || ' ' || c.last_name AS customer, o.order_date, o.total_amount
FROM orders o JOIN customers c ON c.customer_id = o.customer_id
ORDER BY o.order_id LIMIT 20;

-- Q2.2 Product catalogue with category and supplier
SELECT p.sku, p.name, c.name AS category, s.name AS supplier, s.country AS supplier_country
FROM products p
JOIN categories c ON c.category_id = p.category_id
JOIN suppliers  s ON s.supplier_id = p.supplier_id
ORDER BY c.name, p.name LIMIT 30;

-- Q2.3 Customers who never placed an order (anti-join)
SELECT c.customer_id, c.email, c.signup_date
FROM customers c LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL ORDER BY c.signup_date;

-- Q2.4 Products never sold (NOT EXISTS)
SELECT p.product_id, p.name FROM products p
WHERE NOT EXISTS (SELECT 1 FROM order_items oi WHERE oi.product_id = p.product_id);

-- Q2.5 Category with its parent (self join)
SELECT child.name AS category, parent.name AS parent_category
FROM categories child LEFT JOIN categories parent ON parent.category_id = child.parent_category_id
ORDER BY parent.name, child.name;

-- Q2.6 Full order detail: order -> items -> product -> category
SELECT o.order_id, o.order_date, p.name AS product, cat.name AS category,
       oi.quantity, oi.unit_price, oi.discount_pct,
       ROUND(oi.quantity * oi.unit_price * (1 - oi.discount_pct/100.0), 2) AS line_total
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
JOIN products p     ON p.product_id = oi.product_id
JOIN categories cat ON cat.category_id = p.category_id
WHERE o.order_id IN (1, 2, 3) ORDER BY o.order_id;

-- Q2.7 Delivery time in days per order
SELECT o.order_id, sh.carrier, sh.shipped_at, sh.delivered_at,
       CAST(julianday(sh.delivered_at) - julianday(o.order_date) AS INTEGER) AS days_to_deliver
FROM orders o JOIN shipments sh ON sh.order_id = o.order_id
WHERE sh.delivered_at IS NOT NULL LIMIT 20;

-- Q2.8 Orders whose payment amount mismatches order total (should be empty)
SELECT o.order_id, o.total_amount, p.amount
FROM orders o JOIN payments p ON p.order_id = o.order_id
WHERE ABS(o.total_amount - p.amount) > 0.01;

-- Q2.9 Reviewers who also have orders in 'returned' status
SELECT DISTINCT r.customer_id FROM reviews r
WHERE r.customer_id IN (SELECT customer_id FROM orders WHERE status = 'returned') LIMIT 20;

-- Q2.10 Every category x every status (cross join) with order counts
SELECT s.status, COUNT(o.order_id) AS orders
FROM (SELECT 'pending' AS status UNION ALL SELECT 'shipped' UNION ALL SELECT 'delivered'
      UNION ALL SELECT 'cancelled' UNION ALL SELECT 'returned') s
LEFT JOIN orders o ON o.status = s.status GROUP BY s.status;

-- Q2.11 Customer + latest review (correlated subquery)
SELECT c.customer_id, c.first_name,
       (SELECT MAX(review_date) FROM reviews r WHERE r.customer_id = c.customer_id) AS last_review
FROM customers c WHERE last_review IS NOT NULL LIMIT 15;
