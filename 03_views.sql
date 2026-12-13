-- Revenue per line (net of line discount)
CREATE VIEW v_order_lines AS
SELECT oi.order_item_id, oi.order_id, o.customer_id, o.order_date, o.status,
       oi.product_id, oi.quantity, oi.unit_price, oi.discount_pct,
       ROUND(oi.quantity * oi.unit_price * (1 - oi.discount_pct/100.0), 2) AS line_revenue,
       ROUND(oi.quantity * p.unit_cost, 2)                                 AS line_cost
FROM order_items oi
JOIN orders   o ON o.order_id   = oi.order_id
JOIN products p ON p.product_id = oi.product_id;

-- Only revenue-generating orders (not cancelled / pending)
CREATE VIEW v_valid_orders AS
SELECT * FROM orders WHERE status IN ('shipped','delivered');

CREATE VIEW v_monthly_revenue AS
SELECT strftime('%Y-%m', order_date) AS month,
       COUNT(*)                      AS orders,
       ROUND(SUM(total_amount), 2)   AS revenue
FROM v_valid_orders
GROUP BY 1;

CREATE VIEW v_customer_ltv AS
SELECT c.customer_id,
       c.first_name || ' ' || c.last_name AS customer_name,
       c.acquisition_channel,
       c.country,
       COUNT(o.order_id)                  AS orders,
       ROUND(COALESCE(SUM(o.total_amount),0), 2) AS lifetime_value,
       MIN(o.order_date)                  AS first_order,
       MAX(o.order_date)                  AS last_order
FROM customers c
LEFT JOIN v_valid_orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id;

CREATE VIEW v_product_performance AS
SELECT p.product_id, p.sku, p.name AS product_name, cat.name AS category,
       COALESCE(SUM(l.quantity),0)                             AS units_sold,
       ROUND(COALESCE(SUM(l.line_revenue),0),2)                AS revenue,
       ROUND(COALESCE(SUM(l.line_revenue - l.line_cost),0),2)  AS gross_profit,
       ROUND(AVG(r.rating),2)                                  AS avg_rating
FROM products p
JOIN categories cat ON cat.category_id = p.category_id
LEFT JOIN v_order_lines l ON l.product_id = p.product_id AND l.status IN ('shipped','delivered')
LEFT JOIN reviews r ON r.product_id = p.product_id
GROUP BY p.product_id;

CREATE VIEW v_stock_on_hand AS
SELECT p.product_id, p.name, p.sku, COALESCE(SUM(m.quantity),0) AS stock
FROM products p
LEFT JOIN inventory_movements m ON m.product_id = p.product_id
GROUP BY p.product_id;
