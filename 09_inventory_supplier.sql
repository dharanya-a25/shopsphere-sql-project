-- 09 INVENTORY & SUPPLIER ANALYTICS

-- Q9.1 Current stock per product (lowest 15)
SELECT product_id, name, stock FROM v_stock_on_hand ORDER BY stock ASC LIMIT 15;

-- Q9.2 Days of cover = stock / average daily units sold (last 90 days)
WITH recent AS (
  SELECT product_id, -SUM(quantity) / 90.0 AS daily_sales
  FROM inventory_movements
  WHERE movement_type = 'SALE' AND movement_date >= date((SELECT MAX(order_date) FROM orders), '-90 days')
  GROUP BY product_id
)
SELECT s.name, s.stock, ROUND(r.daily_sales, 2) AS daily_sales,
       ROUND(s.stock / r.daily_sales, 0) AS days_of_cover
FROM v_stock_on_hand s JOIN recent r USING (product_id)
WHERE r.daily_sales > 0 ORDER BY days_of_cover ASC LIMIT 15;

-- Q9.3 Reorder suggestions: cover less than supplier lead-time + 14 days safety
WITH recent AS (
  SELECT product_id, -SUM(quantity) / 90.0 AS daily_sales FROM inventory_movements
  WHERE movement_type='SALE' AND movement_date >= date((SELECT MAX(order_date) FROM orders), '-90 days') GROUP BY 1
)
SELECT p.sku, p.name, sup.name AS supplier, sup.lead_time_days, soh.stock,
       ROUND(r.daily_sales,2) AS daily_sales,
       CAST(r.daily_sales * (sup.lead_time_days + 14) AS INT) - soh.stock AS suggested_order_qty
FROM products p
JOIN suppliers sup USING (supplier_id)
JOIN v_stock_on_hand soh USING (product_id)
JOIN recent r USING (product_id)
WHERE p.is_active = 1 AND soh.stock < r.daily_sales * (sup.lead_time_days + 14)
ORDER BY suggested_order_qty DESC;

-- Q9.4 Supplier scorecard: revenue, rating, return rate
SELECT sup.name AS supplier, sup.country, sup.lead_time_days,
       COUNT(DISTINCT p.product_id) AS products,
       ROUND(SUM(l.line_revenue), 0) AS revenue,
       ROUND(AVG(r.rating), 2) AS avg_rating,
       ROUND(100.0 * SUM(l.status = 'returned') / COUNT(*), 2) AS line_return_pct
FROM suppliers sup
JOIN products p USING (supplier_id)
JOIN v_order_lines l ON l.product_id = p.product_id
LEFT JOIN reviews r ON r.product_id = p.product_id
GROUP BY sup.supplier_id ORDER BY revenue DESC;

-- Q9.5 Inventory ledger reconciliation: purchases - sales + returns + adjustments = stock
SELECT movement_type, COUNT(*) AS movements, SUM(quantity) AS net_units FROM inventory_movements GROUP BY 1;

-- Q9.6 Slow movers: stock held but fewer than 60 units sold in the last 180 days
SELECT s.name, s.stock, COALESCE(x.sold, 0) AS sold_180d
FROM v_stock_on_hand s
LEFT JOIN (SELECT product_id, -SUM(quantity) AS sold FROM inventory_movements
           WHERE movement_type='SALE' AND movement_date >= date((SELECT MAX(order_date) FROM orders), '-180 days')
           GROUP BY 1) x USING (product_id)
WHERE COALESCE(x.sold, 0) < 60 ORDER BY s.stock DESC LIMIT 15;

-- Q9.7 Gross margin per product, flag low-margin high-volume items
SELECT product_name, units_sold, revenue, gross_profit,
       ROUND(100.0 * gross_profit / revenue, 1) AS margin_pct
FROM v_product_performance WHERE revenue > 0 AND units_sold > 150
ORDER BY margin_pct ASC LIMIT 10;

-- Q9.8 Price change audit trail
SELECT h.product_id, p.name, h.old_price, h.new_price,
       ROUND(100.0 * (h.new_price - h.old_price) / h.old_price, 1) AS pct_change
FROM price_history h JOIN products p USING (product_id) ORDER BY pct_change DESC;
