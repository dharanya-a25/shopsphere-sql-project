# Data Dictionary

| Table | Rows (approx) | Grain | Notes |
|---|---|---|---|
| customers | 2,000 | one per customer | `acquisition_channel` drives CAC/LTV analysis |
| categories | 15 | one per category | two-level hierarchy via `parent_category_id` |
| suppliers | 12 | one per supplier | `lead_time_days` used for reorder logic |
| products | 150 | one per SKU | `unit_cost` vs `list_price` gives margin; some inactive |
| promotions | 9 | one per promo code | date-bounded discounts |
| orders | 14,000 | one per order | `status` lifecycle: pending, shipped, delivered, cancelled, returned |
| order_items | ~29,000 | one per order line | price and discount frozen at order time |
| payments | ~13,300 | one per attempted payment | cancelled orders may have FAILED payments |
| shipments | ~12,800 | one per shipped order | `delivered_at` NULL while in transit |
| reviews | ~5,000 | one per (customer, product) | UNIQUE constraint prevents duplicates |
| inventory_movements | ~30,000 | one per stock ledger entry | signed quantity: + in, - out; SALE rows created by trigger |
| web_sessions | 25,000 | one per visit | `customer_id` NULL = anonymous |
| web_events | ~42,000 | one per funnel event | view -> add_to_cart -> checkout -> purchase |
| price_history | 12 | one per price change | written by trigger |

## Views
- `v_order_lines`: line-level revenue and cost (the base for profit analysis)
- `v_valid_orders`: orders with status shipped or delivered (the definition of "revenue")
- `v_monthly_revenue`, `v_customer_ltv`, `v_product_performance`, `v_stock_on_hand`

## Triggers
| Trigger | Fires | Effect |
|---|---|---|
| trg_order_item_inventory | AFTER INSERT order_items | writes SALE movement |
| trg_price_audit | AFTER UPDATE list_price | writes price_history |
| trg_cancel_restock | AFTER UPDATE status -> cancelled | writes RETURN movements |
| trg_block_inactive_product | BEFORE INSERT order_items | aborts if product inactive |

## Business definitions
- **Revenue** = `total_amount` of orders with status shipped or delivered (includes shipping fee).
- **Gross profit** = line revenue (net of discount) - quantity x unit_cost; excludes shipping.
- **AOV** = revenue / valid orders.
- **Return rate** = returned orders / all orders.
- **Active customer (month)** = placed at least one valid order in that month.
