-- 1) Every order line decrements inventory automatically
CREATE TRIGGER trg_order_item_inventory
AFTER INSERT ON order_items
BEGIN
    INSERT INTO inventory_movements(product_id, movement_type, quantity, movement_date, order_id)
    VALUES (NEW.product_id, 'SALE', -NEW.quantity,
            (SELECT order_date FROM orders WHERE order_id = NEW.order_id), NEW.order_id);
END;

-- 2) Audit price changes
CREATE TRIGGER trg_price_audit
AFTER UPDATE OF list_price ON products
WHEN OLD.list_price <> NEW.list_price
BEGIN
    INSERT INTO price_history(product_id, old_price, new_price)
    VALUES (OLD.product_id, OLD.list_price, NEW.list_price);
END;

-- 3) Cancelled orders return stock
CREATE TRIGGER trg_cancel_restock
AFTER UPDATE OF status ON orders
WHEN NEW.status = 'cancelled' AND OLD.status <> 'cancelled'
BEGIN
    INSERT INTO inventory_movements(product_id, movement_type, quantity, movement_date, order_id)
    SELECT product_id, 'RETURN', quantity, date('now'), NEW.order_id
    FROM order_items WHERE order_id = NEW.order_id;
END;

-- 4) Block selling inactive products
CREATE TRIGGER trg_block_inactive_product
BEFORE INSERT ON order_items
WHEN (SELECT is_active FROM products WHERE product_id = NEW.product_id) = 0
BEGIN
    SELECT RAISE(ABORT, 'Cannot order an inactive product');
END;
