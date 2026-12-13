-- Each check returns the number of OFFENDING rows. 0 = pass.
-- Lines: -- CHECK <severity> <name>   (severity: ERROR fails the run, WARN only reports)

-- CHECK ERROR orphan_order_items
SELECT COUNT(*) FROM order_items oi LEFT JOIN orders o USING (order_id) WHERE o.order_id IS NULL;

-- CHECK ERROR orphan_orders
SELECT COUNT(*) FROM orders o LEFT JOIN customers c USING (customer_id) WHERE c.customer_id IS NULL;

-- CHECK ERROR order_total_matches_items
SELECT COUNT(*) FROM orders o JOIN (
  SELECT order_id, SUM(quantity * unit_price * (1 - discount_pct/100.0)) AS s FROM order_items GROUP BY order_id) x USING (order_id)
WHERE ABS(o.total_amount - (x.s + o.shipping_fee)) > 0.02;

-- CHECK ERROR orders_without_items
SELECT COUNT(*) FROM orders WHERE order_id NOT IN (SELECT order_id FROM order_items);

-- CHECK ERROR delivered_before_shipped
SELECT COUNT(*) FROM shipments WHERE delivered_at IS NOT NULL AND delivered_at < shipped_at;

-- CHECK ERROR shipped_before_ordered
SELECT COUNT(*) FROM shipments s JOIN orders o USING (order_id) WHERE s.shipped_at < o.order_date;

-- CHECK ERROR order_before_customer_signup
SELECT COUNT(*) FROM orders o JOIN customers c USING (customer_id) WHERE o.order_date < c.signup_date;

-- CHECK ERROR review_before_order
SELECT COUNT(*) FROM reviews r WHERE NOT EXISTS (
  SELECT 1 FROM orders o JOIN order_items oi USING (order_id)
  WHERE o.customer_id = r.customer_id AND oi.product_id = r.product_id AND o.order_date <= r.review_date);

-- CHECK ERROR duplicate_emails
SELECT COUNT(*) FROM (SELECT email FROM customers GROUP BY lower(email) HAVING COUNT(*) > 1);

-- CHECK ERROR price_below_cost
SELECT COUNT(*) FROM products WHERE list_price < unit_cost;

-- CHECK ERROR payment_for_cancelled_marked_paid
SELECT COUNT(*) FROM payments p JOIN orders o USING (order_id) WHERE o.status = 'cancelled' AND p.status = 'PAID';

-- CHECK ERROR funnel_out_of_order
SELECT COUNT(*) FROM web_events p WHERE p.event_type = 'purchase'
  AND NOT EXISTS (SELECT 1 FROM web_events c WHERE c.session_id = p.session_id AND c.event_type = 'checkout');

-- CHECK ERROR foreign_key_violations
SELECT COUNT(*) FROM pragma_foreign_key_check;

-- CHECK WARN negative_stock_products
SELECT COUNT(*) FROM v_stock_on_hand WHERE stock < 0;

-- CHECK WARN inactive_products_with_stock
SELECT COUNT(*) FROM products p JOIN v_stock_on_hand s USING (product_id) WHERE p.is_active = 0 AND s.stock > 0;
