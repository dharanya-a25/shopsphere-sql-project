# ShopSphere query report


## 01_basic_select.sql

### Q1.1 Ten most recent orders  
_10 row(s)_

| order_id | customer_id | order_date | status | total_amount |
|---|---|---|---|---|
| 13962 | 1 | 2026-09-30 | cancelled | 672.55 |
| 13668 | 298 | 2026-09-30 | shipped | 5826.85 |
| 13475 | 376 | 2026-09-30 | cancelled | 624.36 |
| 12453 | 892 | 2026-09-30 | cancelled | 1242.52 |
| 12239 | 1946 | 2026-09-30 | pending | 57.11 |
| 12056 | 1678 | 2026-09-30 | shipped | 226.2 |
| 11960 | 367 | 2026-09-30 | pending | 655.42 |
| 11925 | 841 | 2026-09-30 | cancelled | 423.44 |

### Q1.2 Indian customers who signed up via referral in 2025  
_40 row(s)_

| customer_id | first_name | last_name | city | signup_date |
|---|---|---|---|---|
| 1254 | Karthik | Lewis | Chennai | 2025-01-07 |
| 747 | Rohan | Johnson | Pune | 2025-01-14 |
| 419 | Neha | Patel | Hyderabad | 2025-01-19 |
| 717 | Mia | Davis | Chennai | 2025-01-22 |
| 1052 | Divya | Lewis | Kolkata | 2025-01-25 |
| 390 | Priya | Smith | Kolkata | 2025-03-04 |
| 1528 | Neha | Lewis | Hyderabad | 2025-03-07 |
| 407 | Kavya | Patel | Hyderabad | 2025-03-11 |

### Q1.3 Distinct cities per country  
_14 row(s)_

| country | city |
|---|---|
| India | Bengaluru |
| India | Chennai |
| India | Delhi |
| India | Hyderabad |
| India | Kolkata |
| India | Mumbai |
| India | Pune |
| Singapore | Singapore |

### Q1.4 Products priced between 100 and 300 whose name contains 'Pro'  
_0 row(s)_

### Q1.5 Orders in specific statuses  
_20 row(s)_

| order_id | status | total_amount |
|---|---|---|
| 1413 | cancelled | 6866.61 |
| 13911 | cancelled | 6644.07 |
| 3472 | cancelled | 6635.53 |
| 4958 | cancelled | 6490.27 |
| 2386 | returned | 6080.48 |
| 9548 | cancelled | 5952.05 |
| 9701 | cancelled | 5928.76 |
| 6845 | cancelled | 5920.23 |

### Q1.6 Price tier labels with CASE  
_150 row(s)_

| name | list_price | price_tier |
|---|---|---|
| Mystery D15 | 6.88 | Budget |
| Novel A1 | 9.61 | Budget |
| Mystery A3 | 9.74 | Budget |
| Mystery C11 | 10.06 | Budget |
| Pressure Cooker A2 | 11.33 | Budget |
| Knife Set C11 | 11.64 | Budget |
| Novel C9 | 11.77 | Budget |
| Thriller D14 | 11.9 | Budget |

### Q1.7 Orders that used a promo vs not (NULL handling)  
_25 row(s)_

| order_id | promo | total_amount |
|---|---|---|
| 381 | NO PROMO | 21.5 |
| 1575 | 1 | 240.44 |
| 1686 | 1 | 79.15 |
| 1710 | 1 | 383.6 |
| 2306 | NO PROMO | 119.13 |
| 3003 | 1 | 194.06 |
| 3057 | NO PROMO | 215.62 |
| 3300 | NO PROMO | 14.61 |

### Q1.8 Customer age from birth_date  
_10 row(s)_

| customer_id | first_name | birth_date | age |
|---|---|---|---|
| 397 | Arjun | 1960-10-15 | 66 |
| 426 | Ava | 1960-08-04 | 66 |
| 462 | Ananya | 1960-10-02 | 66 |
| 481 | Isha | 1960-12-11 | 66 |
| 483 | Mason | 1960-08-24 | 66 |
| 561 | Sanjay | 1960-08-03 | 66 |
| 600 | Olivia | 1960-09-23 | 66 |
| 601 | Priya | 1960-01-28 | 66 |

### Q1.9 Orders placed on weekends (0 = Sunday in SQLite)  
_20 row(s)_

| order_id | order_date | dow |
|---|---|---|
| 10634 | 2023-01-28 | 6 |
| 4196 | 2023-02-11 | 6 |
| 7851 | 2023-02-11 | 6 |
| 3500 | 2023-02-12 | 0 |
| 9195 | 2023-02-25 | 6 |
| 2839 | 2023-03-04 | 6 |
| 4946 | 2023-03-11 | 6 |
| 147 | 2023-04-02 | 0 |

### Q1.10 Customers without a state value or inactive  
_20 row(s)_

| customer_id | email | is_active |
|---|---|---|
| 36 | lucas.smith36@example.com | 0 |
| 90 | manoj.pillai90@example.com | 0 |
| 97 | aditya.davis97@example.com | 0 |
| 120 | sneha.lewis120@example.com | 0 |
| 121 | sophia.clark121@example.com | 0 |
| 132 | pooja.pillai132@example.com | 0 |
| 155 | ananya.singh155@example.com | 0 |
| 162 | arjun.clark162@example.com | 0 |

### Q1.11 Paginated listing (page 3, 15 per page)  
_15 row(s)_

| product_id | name | list_price |
|---|---|---|
| 31 | Earbuds A1 | 219.01 |
| 32 | Headphones A2 | 334.42 |
| 33 | Speaker A3 | 123.59 |
| 34 | Soundbar A4 | 95.22 |
| 35 | Earbuds B5 | 43.69 |
| 36 | Headphones B6 | 271.55 |
| 37 | Speaker B7 | 70.32 |
| 38 | Soundbar B8 | 338.06 |

### Q1.12 Products created per year  
_3 row(s)_

| year | new_products |
|---|---|
| 2022 | 45 |
| 2023 | 79 |
| 2024 | 26 |


## 02_joins.sql

### Q2.1 Orders with customer name  
_20 row(s)_

| order_id | customer | order_date | total_amount |
|---|---|---|---|
| 1 | Divya Wilson | 2026-03-29 | 1819.38 |
| 2 | Mason Johnson | 2026-05-06 | 547.47 |
| 3 | Karthik Smith | 2025-11-30 | 1317.06 |
| 4 | Manoj Menon | 2025-02-11 | 408.74 |
| 5 | Pooja Davis | 2026-08-04 | 234.65 |
| 6 | Sophia Reddy | 2026-03-10 | 565.83 |
| 7 | Noah Iyer | 2026-03-06 | 457.07 |
| 8 | Ava Gupta | 2025-05-15 | 22.77 |

### Q2.2 Product catalogue with category and supplier  
_30 row(s)_

| sku | name | category | supplier | supplier_country |
|---|---|---|---|---|
| SKU-0031 | Earbuds A1 | Audio | Corex Global | China |
| SKU-0035 | Earbuds B5 | Audio | BlueLine Supply | USA |
| SKU-0039 | Earbuds C9 | Audio | Keystone Ltd | Germany |
| SKU-0043 | Earbuds D13 | Audio | BlueLine Supply | USA |
| SKU-0032 | Headphones A2 | Audio | Apex Traders | India |
| SKU-0036 | Headphones B6 | Audio | Horizon Distributors | India |
| SKU-0040 | Headphones C10 | Audio | Horizon Distributors | India |
| SKU-0044 | Headphones D14 | Audio | Delta Wholesale | India |

### Q2.3 Customers who never placed an order (anti-join)  
_31 row(s)_

| customer_id | email | signup_date |
|---|---|---|
| 170 | kavya.kumar170@example.com | 2023-05-18 |
| 370 | lucas.singh370@example.com | 2023-06-03 |
| 238 | rahul.patel238@example.com | 2023-09-29 |
| 61 | mia.iyer61@example.com | 2023-11-15 |
| 1079 | neha.lewis1079@example.com | 2023-11-20 |
| 603 | pooja.kumar603@example.com | 2023-12-22 |
| 882 | isha.pillai882@example.com | 2024-02-05 |
| 34 | isha.singh34@example.com | 2024-02-16 |

### Q2.4 Products never sold (NOT EXISTS)  
_0 row(s)_

### Q2.5 Category with its parent (self join)  
_15 row(s)_

| category | parent_category |
|---|---|
| Books |  |
| Electronics |  |
| Fashion |  |
| Home & Kitchen |  |
| Sports |  |
| Fiction | Books |
| Technical | Books |
| Audio | Electronics |

### Q2.6 Full order detail: order -> items -> product -> category  
_12 row(s)_

| order_id | order_date | product | category | quantity | unit_price | discount_pct | line_total |
|---|---|---|---|---|---|---|---|
| 1 | 2026-03-29 | Headphones C10 | Audio | 1 | 140.1 | 0.0 | 140.1 |
| 1 | 2026-03-29 | Earbuds D13 | Audio | 1 | 252.13 | 0.0 | 252.13 |
| 1 | 2026-03-29 | Speaker C11 | Audio | 1 | 98.05 | 0.0 | 98.05 |
| 1 | 2026-03-29 | Phone Pro A2 | Mobiles | 2 | 664.55 | 0.0 | 1329.1 |
| 2 | 2026-05-06 | Yoga Mat D13 | Fitness | 1 | 190.48 | 0.0 | 190.48 |
| 2 | 2026-05-06 | Knife Set C11 | Cookware | 2 | 11.64 | 0.0 | 23.28 |
| 2 | 2026-05-06 | Pot B8 | Cookware | 2 | 117.83 | 0.0 | 235.66 |
| 2 | 2026-05-06 | Speaker C11 | Audio | 1 | 98.05 | 0.0 | 98.05 |

### Q2.7 Delivery time in days per order  
_20 row(s)_

| order_id | carrier | shipped_at | delivered_at | days_to_deliver |
|---|---|---|---|---|
| 1 | BlueDart | 2026-03-30 | 2026-04-01 | 3 |
| 2 | Delhivery | 2026-05-09 | 2026-05-11 | 5 |
| 3 | EcomExpress | 2025-11-30 | 2025-12-03 | 3 |
| 4 | BlueDart | 2025-02-11 | 2025-02-13 | 2 |
| 5 | DHL | 2026-08-05 | 2026-08-13 | 9 |
| 6 | Delhivery | 2026-03-11 | 2026-03-14 | 4 |
| 7 | EcomExpress | 2026-03-09 | 2026-03-14 | 8 |
| 9 | Delhivery | 2023-10-04 | 2023-10-06 | 4 |

### Q2.8 Orders whose payment amount mismatches order total (should be empty)  
_0 row(s)_

### Q2.9 Reviewers who also have orders in 'returned' status  
_20 row(s)_

| customer_id |
|---|
| 389 |
| 451 |
| 647 |
| 743 |
| 764 |
| 900 |
| 1183 |
| 1535 |

### Q2.10 Every category x every status (cross join) with order counts  
_5 row(s)_

| status | orders |
|---|---|
| cancelled | 1083 |
| delivered | 11838 |
| pending | 132 |
| returned | 676 |
| shipped | 271 |

### Q2.11 Customer + latest review (correlated subquery)  
_15 row(s)_

| customer_id | first_name | last_review |
|---|---|---|
| 1 | Ananya | 2026-09-11 |
| 2 | Sneha | 2026-09-23 |
| 3 | Rohan | 2026-09-26 |
| 4 | Ava | 2025-01-13 |
| 5 | Sanjay | 2026-05-17 |
| 6 | Lakshmi | 2026-07-27 |
| 8 | Ethan | 2026-04-03 |
| 9 | Isha | 2026-09-12 |


## 03_aggregations.sql

### Q3.1 Headline KPIs  
_1 row(s)_

| orders | revenue | aov | buyers |
|---|---|---|---|
| 12109 | 9535960.11 | 787.51 | 1954 |

### Q3.2 Monthly revenue  
_45 row(s)_

| month | orders | revenue |
|---|---|---|
| 2023-01 | 1 | 117.83 |
| 2023-02 | 7 | 5820.84 |
| 2023-03 | 7 | 4800.48 |
| 2023-04 | 26 | 17866.14 |
| 2023-05 | 23 | 16981.33 |
| 2023-06 | 33 | 22523.43 |
| 2023-07 | 34 | 26823.73 |
| 2023-08 | 47 | 43333.52 |

### Q3.3 Revenue and profit by category (leaf level)  
_10 row(s)_

| category | units | revenue | gross_profit | margin_pct |
|---|---|---|---|---|
| Laptops | 3629 | 4447028.79 | 1413993.96 | 31.8 |
| Mobiles | 2477 | 1344897.63 | 492848.25 | 36.6 |
| Fitness | 6602 | 1137097.46 | 316362.11 | 27.8 |
| Furniture | 1853 | 1054025.23 | 328117.51 | 31.1 |
| Audio | 4239 | 727764.14 | 334800.68 | 46.0 |
| Men's Wear | 3313 | 239984.62 | 75152.1 | 31.3 |
| Women's Wear | 2663 | 238369.16 | 76282.95 | 32.0 |
| Cookware | 2074 | 165447.2 | 49148.35 | 29.7 |

### Q3.4 Revenue by acquisition channel and customer count  
_5 row(s)_

| acquisition_channel | customers | revenue | revenue_per_customer |
|---|---|---|---|
| organic | 686 | 3617211.05 | 5272.9 |
| paid_search | 478 | 2208617.09 | 4620.54 |
| social | 353 | 1625776.5 | 4605.6 |
| email | 205 | 1058656.4 | 5164.18 |
| referral | 232 | 1025699.07 | 4421.12 |

### Q3.5 Cities with more than 100 orders (HAVING)  
_14 row(s)_

| country | city | orders |
|---|---|---|
| India | Kolkata | 1618 |
| India | Hyderabad | 1617 |
| India | Chennai | 1517 |
| India | Delhi | 1381 |
| India | Pune | 1285 |
| India | Bengaluru | 1255 |
| India | Mumbai | 1173 |
| Singapore | Singapore | 721 |

### Q3.6 Pivot: orders per year by status (conditional aggregation)  
_4 row(s)_

| year | delivered | cancelled | returned | in_flight | total |
|---|---|---|---|---|---|
| 2023 | 516 | 34 | 26 | 0 | 576 |
| 2024 | 1692 | 152 | 99 | 0 | 1943 |
| 2025 | 4009 | 314 | 217 | 0 | 4540 |
| 2026 | 5621 | 583 | 334 | 403 | 6941 |

### Q3.7 Return and cancellation rates by month  
_45 row(s)_

| month | return_rate_pct | cancel_rate_pct |
|---|---|---|
| 2023-01 | 0.0 | 0.0 |
| 2023-02 | 12.5 | 0.0 |
| 2023-03 | 0.0 | 22.22 |
| 2023-04 | 7.14 | 0.0 |
| 2023-05 | 3.7 | 11.11 |
| 2023-06 | 0.0 | 10.81 |
| 2023-07 | 12.5 | 2.5 |
| 2023-08 | 3.7 | 9.26 |

### Q3.8 Subtotals with a ROLLUP-style UNION ALL (SQLite has no ROLLUP)  
_21 row(s)_

| year | country | revenue |
|---|---|---|
| 2023 | India | 307814.93 |
| 2023 | Singapore | 28905.48 |
| 2023 | UK | 21251.41 |
| 2023 | USA | 66056.67 |
| 2023 | ALL COUNTRIES | 424028.49 |
| 2024 | India | 960446.47 |
| 2024 | Singapore | 74978.79 |
| 2024 | UK | 96494.35 |

### Q3.9 Payment method share  
_5 row(s)_

| method | payments | pct |
|---|---|---|
| card | 4866 | 39.8 |
| upi | 3697 | 30.2 |
| cod | 1549 | 12.7 |
| wallet | 1168 | 9.5 |
| paypal | 961 | 7.9 |

### Q3.10 Basket size distribution  
_5 row(s)_

| items_in_order | orders |
|---|---|
| 1 | 5654 |
| 2 | 4344 |
| 3 | 2161 |
| 4 | 1297 |
| 5 | 544 |

### Q3.11 Average rating and review count by category  
_10 row(s)_

| category | reviews | avg_rating |
|---|---|---|
| Fitness | 949 | 4.13 |
| Furniture | 310 | 4.03 |
| Technical | 371 | 4.01 |
| Audio | 630 | 3.97 |
| Laptops | 564 | 3.94 |
| Cookware | 341 | 3.87 |
| Fiction | 578 | 3.84 |
| Men's Wear | 540 | 3.78 |

### Q3.12 Promo effectiveness: AOV with vs without promo  
_2 row(s)_

| bucket | orders | aov |
|---|---|---|
| no promo | 10719 | 799.05 |
| promo | 1390 | 698.49 |


## 04_window_functions.sql

### Q4.1 Latest order per customer (ROW_NUMBER)  
_20 row(s)_

| customer_id | order_id | order_date | total_amount | rn |
|---|---|---|---|---|
| 1 | 13962 | 2026-09-30 | 672.55 | 1 |
| 2 | 12900 | 2026-09-04 | 3590.87 | 1 |
| 3 | 2243 | 2026-08-27 | 143.17 | 1 |
| 4 | 10762 | 2025-07-11 | 13.65 | 1 |
| 5 | 10387 | 2026-09-26 | 40.18 | 1 |
| 6 | 9791 | 2026-07-21 | 914.91 | 1 |
| 7 | 7734 | 2026-09-20 | 81.68 | 1 |
| 8 | 7097 | 2026-03-11 | 960.06 | 1 |

### Q4.2 Top 3 products by revenue within each category (RANK)  
_30 row(s)_

| category | product_name | revenue | rnk |
|---|---|---|---|
| Audio | Speaker A3 | 33538569.4 | 1 |
| Audio | Earbuds D13 | 19590931.08 | 2 |
| Audio | Speaker D15 | 3100703.04 | 3 |
| Cookware | Pot B8 | 1087242.0 | 1 |
| Cookware | Pot A4 | 895371.4 | 2 |
| Cookware | Pressure Cooker B6 | 563047.74 | 3 |
| Fiction | Mystery C11 | 1588099.0 | 1 |
| Fiction | Novel A1 | 1454071.63 | 2 |

### Q4.3 Running total of revenue  
_45 row(s)_

| month | revenue | cumulative_revenue |
|---|---|---|
| 2023-01 | 117.83 | 117.83 |
| 2023-02 | 5820.84 | 5938.67 |
| 2023-03 | 4800.48 | 10739.15 |
| 2023-04 | 17866.14 | 28605.29 |
| 2023-05 | 16981.33 | 45586.62 |
| 2023-06 | 22523.43 | 68110.05 |
| 2023-07 | 26823.73 | 94933.78 |
| 2023-08 | 43333.52 | 138267.3 |

### Q4.4 3-month moving average  
_45 row(s)_

| month | revenue | ma_3m |
|---|---|---|
| 2023-01 | 117.83 | 117.83 |
| 2023-02 | 5820.84 | 2969.34 |
| 2023-03 | 4800.48 | 3579.72 |
| 2023-04 | 17866.14 | 9495.82 |
| 2023-05 | 16981.33 | 13215.98 |
| 2023-06 | 22523.43 | 19123.63 |
| 2023-07 | 26823.73 | 22109.5 |
| 2023-08 | 43333.52 | 30893.56 |

### Q4.5 Month-over-month growth (LAG)  
_45 row(s)_

| month | revenue | prev_revenue | mom_pct |
|---|---|---|---|
| 2023-01 | 117.83 |  |  |
| 2023-02 | 5820.84 | 117.83 | 4840.0 |
| 2023-03 | 4800.48 | 5820.84 | -17.5 |
| 2023-04 | 17866.14 | 4800.48 | 272.2 |
| 2023-05 | 16981.33 | 17866.14 | -5.0 |
| 2023-06 | 22523.43 | 16981.33 | 32.6 |
| 2023-07 | 26823.73 | 22523.43 | 19.1 |
| 2023-08 | 43333.52 | 26823.73 | 61.5 |

### Q4.6 Customer deciles by lifetime value (NTILE)  
_10 row(s)_

| decile | customers | ltv | pct_of_total |
|---|---|---|---|
| 1 | 196 | 3598673.79 | 37.7 |
| 2 | 196 | 1616746.69 | 17.0 |
| 3 | 196 | 1178037.66 | 12.4 |
| 4 | 196 | 925576.33 | 9.7 |
| 5 | 195 | 717140.32 | 7.5 |
| 6 | 195 | 551504.6 | 5.8 |
| 7 | 195 | 417790.11 | 4.4 |
| 8 | 195 | 293481.19 | 3.1 |

### Q4.7 Days between consecutive orders per customer  
_25 row(s)_

| customer_id | order_id | order_date | days_since_prev |
|---|---|---|---|
| 1 | 3897 | 2026-07-30 |  |
| 1 | 206 | 2026-08-08 | 9 |
| 1 | 5668 | 2026-08-15 | 7 |
| 1 | 11414 | 2026-08-28 | 13 |
| 1 | 11478 | 2026-09-25 | 28 |
| 1 | 13962 | 2026-09-30 | 5 |
| 2 | 8601 | 2025-04-24 |  |
| 2 | 6256 | 2025-05-13 | 19 |

### Q4.8 First and most recent product each customer bought (FIRST_VALUE / LAST_VALUE)  
_15 row(s)_

| customer_id | first_product | last_product |
|---|---|---|
| 1 | 138 | 105 |
| 2 | 2 | 128 |
| 3 | 42 | 68 |
| 4 | 64 | 106 |
| 5 | 33 | 88 |
| 6 | 121 | 40 |
| 7 | 105 | 128 |
| 8 | 148 | 128 |

### Q4.9 Each order as % of its customer's total spend  
_20 row(s)_

| customer_id | order_id | total_amount | pct_of_customer |
|---|---|---|---|
| 1 | 206 | 463.8 | 17.0 |
| 1 | 3897 | 215.62 | 7.9 |
| 1 | 5668 | 63.61 | 2.3 |
| 1 | 11478 | 1992.63 | 72.8 |
| 2 | 254 | 2523.89 | 13.4 |
| 2 | 759 | 565.83 | 3.0 |
| 2 | 1437 | 165.55 | 0.9 |
| 2 | 1643 | 848.81 | 4.5 |

### Q4.10 DENSE_RANK of suppliers by units sold  
_12 row(s)_

| supplier | units | rnk |
|---|---|---|
| GreenLeaf Co | 8173 | 1 |
| EverGreen Imports | 4782 | 2 |
| BlueLine Supply | 4057 | 3 |
| Lotus Exports | 3129 | 4 |
| Corex Global | 2961 | 5 |
| Jade Partners | 2951 | 6 |
| FastTrack Goods | 2783 | 7 |
| Apex Traders | 2287 | 8 |

### Q4.11 Cumulative share of customers acquired per month  
_44 row(s)_

| month | new_customers | total_customers |
|---|---|---|
| 2023-01 | 34 | 34 |
| 2023-02 | 37 | 71 |
| 2023-03 | 55 | 126 |
| 2023-04 | 38 | 164 |
| 2023-05 | 43 | 207 |
| 2023-06 | 47 | 254 |
| 2023-07 | 49 | 303 |
| 2023-08 | 53 | 356 |

### Q4.12 Price rank percentile within category  
_30 row(s)_

| category | name | list_price | price_percentile |
|---|---|---|---|
| Audio | Earbuds B5 | 43.69 | 0.0 |
| Audio | Speaker B7 | 70.32 | 0.07 |
| Audio | Earbuds C9 | 82.39 | 0.14 |
| Audio | Soundbar A4 | 95.22 | 0.21 |
| Audio | Speaker C11 | 98.05 | 0.29 |
| Audio | Speaker A3 | 123.59 | 0.36 |
| Audio | Headphones C10 | 140.1 | 0.43 |
| Audio | Soundbar C12 | 200.56 | 0.5 |


## 05_ctes_recursive.sql

### Q5.1 Multi-step CTE: customers whose spend is above their channel's average  
_15 row(s)_

| customer_id | acquisition_channel | lifetime_value | channel_avg |
|---|---|---|---|
| 334 | organic | 99067.11 | 5272.9 |
| 10 | organic | 87600.58 | 5272.9 |
| 1587 | organic | 76022.49 | 5272.9 |
| 1033 | email | 75282.76 | 5164.18 |
| 161 | organic | 51728.11 | 5272.9 |
| 793 | organic | 49016.91 | 5272.9 |
| 1254 | referral | 48410.33 | 4421.12 |
| 120 | email | 43295.77 | 5164.18 |

### Q5.2 Recursive: category hierarchy with full path  
_15 row(s)_

| depth | path |
|---|---|
| 0 | Books |
| 1 | Books > Fiction |
| 1 | Books > Technical |
| 0 | Electronics |
| 1 | Electronics > Audio |
| 1 | Electronics > Laptops |
| 1 | Electronics > Mobiles |
| 0 | Fashion |

### Q5.3 Recursive: generate a calendar and find days with zero orders in Q1 2023  
_74 row(s)_

| day_without_orders |
|---|
| 2023-01-01 |
| 2023-01-02 |
| 2023-01-03 |
| 2023-01-04 |
| 2023-01-05 |
| 2023-01-06 |
| 2023-01-07 |
| 2023-01-08 |

### Q5.4 Revenue by category roll-up to PARENT category (recursive + join)  
_15 row(s)_

| category | revenue |
|---|---|
| Electronics | 6519690.56 |
| Laptops | 4447028.79 |
| Mobiles | 1344897.63 |
| Home & Kitchen | 1219472.43 |
| Sports | 1137097.46 |
| Fitness | 1137097.46 |
| Furniture | 1054025.23 |
| Audio | 727764.14 |

### Q5.5 Gaps and islands: longest streak of consecutive months with an order, per customer  
_10 row(s)_

| customer_id | streak_months |
|---|---|
| 1587 | 26 |
| 10 | 20 |
| 334 | 19 |
| 1033 | 14 |
| 10 | 13 |
| 1033 | 13 |
| 1977 | 13 |
| 793 | 12 |

### Q5.6 Reusable CTE chain: revenue, then rank, then cumulative Pareto  
_15 row(s)_

| product_name | revenue | cum_pct |
|---|---|---|
| Resistance Bands A3 | 218344451.8 | 28.4 |
| Laptop Gaming B7 | 103944367.45 | 41.9 |
| Yoga Mat D13 | 99479256.8 | 54.8 |
| Laptop Pro A2 | 60704492.94 | 62.7 |
| Speaker A3 | 33538569.4 | 67.1 |
| Phone Pro A2 | 33078728.97 | 71.4 |
| Laptop Gaming D15 | 31774428.92 | 75.5 |
| Laptop Air A1 | 26638249.56 | 79.0 |

### Q5.7 Customers with orders in every year of the dataset  
_20 row(s)_

| customer_id |
|---|
| 10 |
| 19 |
| 43 |
| 80 |
| 81 |
| 129 |
| 160 |
| 184 |


## 06_cohort_retention.sql

### Q6.1 Cohort sizes  
_12 row(s)_

| cohort | customers |
|---|---|
| 2023-01 | 34 |
| 2023-02 | 37 |
| 2023-03 | 55 |
| 2023-04 | 38 |
| 2023-05 | 43 |
| 2023-06 | 47 |
| 2023-07 | 49 |
| 2023-08 | 53 |

### Q6.2 Retention matrix (long format): % of cohort active N months after signup  
_21 row(s)_

| cohort_month | size | month_index | active | retention_pct |
|---|---|---|---|---|
| 2024-01 | 38 | 0 | 5 | 13.2 |
| 2024-01 | 38 | 1 | 8 | 21.1 |
| 2024-01 | 38 | 2 | 11 | 28.9 |
| 2024-01 | 38 | 3 | 8 | 21.1 |
| 2024-01 | 38 | 4 | 6 | 15.8 |
| 2024-01 | 38 | 5 | 3 | 7.9 |
| 2024-01 | 38 | 6 | 6 | 15.8 |
| 2024-02 | 37 | 0 | 3 | 8.1 |

### Q6.3 Pivoted retention for 2024 cohorts (M0..M6)  
_12 row(s)_

| cohort_month | m0 | m1 | m2 | m3 | m6 |
|---|---|---|---|---|---|
| 2024-01 | 5 | 8 | 11 | 8 | 6 |
| 2024-02 | 3 | 8 | 7 | 3 | 4 |
| 2024-03 | 5 | 9 | 9 | 12 | 5 |
| 2024-04 | 8 | 7 | 10 | 8 | 7 |
| 2024-05 | 5 | 7 | 8 | 10 | 6 |
| 2024-06 | 3 | 4 | 10 | 8 | 9 |
| 2024-07 | 4 | 7 | 13 | 11 | 12 |
| 2024-08 | 5 | 6 | 4 | 16 | 4 |

### Q6.4 Time from signup to first order  
_4 row(s)_

| bucket | customers |
|---|---|
| 0-7d | 209 |
| 8-30d | 372 |
| 31-90d | 515 |
| 90d+ | 858 |

### Q6.5 Repeat purchase rate by acquisition channel  
_5 row(s)_

| acquisition_channel | buyers | repeat_buyers | repeat_rate_pct |
|---|---|---|---|
| social | 353 | 332 | 94.1 |
| referral | 232 | 217 | 93.5 |
| paid_search | 478 | 441 | 92.3 |
| email | 205 | 189 | 92.2 |
| organic | 686 | 623 | 90.8 |


## 07_rfm_segmentation.sql

### Q7.1 RFM scores 1..5 per customer  
_15 row(s)_

| customer_id | recency_days | frequency | monetary | r | f | m |
|---|---|---|---|---|---|---|
| 334 | 16 | 112 | 99067.11 | 5 | 5 | 5 |
| 10 | 28 | 102 | 87600.58 | 4 | 5 | 5 |
| 1587 | 22 | 92 | 76022.49 | 5 | 5 | 5 |
| 1033 | 40 | 84 | 75282.76 | 4 | 5 | 5 |
| 161 | 9 | 71 | 51728.11 | 5 | 5 | 5 |
| 793 | 31 | 39 | 49016.91 | 4 | 5 | 5 |
| 1254 | 17 | 56 | 48410.33 | 5 | 5 | 5 |
| 120 | 4 | 62 | 43295.77 | 5 | 5 | 5 |

### Q7.2 Segment labels and their business value  
_6 row(s)_

| segment | customers | avg_recency | avg_orders | revenue | revenue_pct |
|---|---|---|---|---|---|
| Champions | 440 | 27.0 | 12.6 | 4461029.0 | 46.8 |
| Loyal | 386 | 65.0 | 6.6 | 1930293.0 | 20.2 |
| At Risk (high value) | 183 | 207.0 | 7.8 | 1248998.0 | 13.1 |
| Needs Attention | 308 | 195.0 | 3.5 | 801861.0 | 8.4 |
| Hibernating | 435 | 370.0 | 2.3 | 735091.0 | 7.7 |
| New / Promising | 202 | 30.0 | 2.6 | 358689.0 | 3.8 |

### Q7.3 Customers inactive for 180+ days who were previously high spenders (win-back list)  
_20 row(s)_

| customer_id | customer_name | orders | lifetime_value | last_order |
|---|---|---|---|---|
| 404 | Isha Rao | 15 | 21523.48 | 2026-03-22 |
| 1242 | Mason Iyer | 16 | 15903.86 | 2026-04-01 |
| 160 | Liam Lewis | 13 | 15160.69 | 2026-04-01 |
| 1772 | Neha Pillai | 21 | 14437.43 | 2026-02-17 |
| 1064 | Pooja Nair | 8 | 14203.95 | 2026-02-04 |
| 792 | Ananya Brown | 4 | 12985.7 | 2025-11-07 |
| 479 | Vikram Taylor | 7 | 12429.16 | 2026-03-20 |
| 1980 | Ananya Brown | 8 | 11525.12 | 2025-12-05 |

### Q7.4 Pareto: what share of revenue do the top 20% of customers drive?  
_1 row(s)_

| top20_revenue_share_pct |
|---|
| 54.5 |


## 08_funnel_analysis.sql

### Q8.1 Overall funnel with step and cumulative conversion  
_4 row(s)_

| event_type | sessions | pct_of_views | step_conversion |
|---|---|---|---|
| view | 25000 | 100.0 |  |
| add_to_cart | 8774 | 35.1 | 35.1 |
| checkout | 4926 | 19.7 | 56.1 |
| purchase | 3623 | 14.5 | 73.5 |

### Q8.2 Funnel by device (one row per device, one column per step)  
_3 row(s)_

| device | views | carts | checkouts | purchases | session_conversion_pct |
|---|---|---|---|---|---|
| desktop | 8436 | 3577 | 2009 | 1474 | 17.47 |
| tablet | 2055 | 697 | 404 | 290 | 14.11 |
| mobile | 14509 | 4500 | 2513 | 1859 | 12.81 |

### Q8.3 Funnel by traffic source  
_5 row(s)_

| traffic_source | sessions | cart_rate | purchase_rate |
|---|---|---|---|
| organic | 8527 | 35.3 | 14.93 |
| direct | 3467 | 35.4 | 14.85 |
| email | 2492 | 36.8 | 14.37 |
| social | 4537 | 34.5 | 14.17 |
| paid_search | 5977 | 34.4 | 13.95 |

### Q8.4 Cart abandonment: sessions that reached cart but never purchased, by month  
_12 row(s)_

| month | cart_sessions | abandoned | abandon_pct |
|---|---|---|---|
| 2026-09 | 178 | 95 | 53.4 |
| 2026-08 | 194 | 108 | 55.7 |
| 2026-07 | 214 | 124 | 57.9 |
| 2026-06 | 191 | 127 | 66.5 |
| 2026-05 | 192 | 112 | 58.3 |
| 2026-04 | 204 | 128 | 62.7 |
| 2026-03 | 229 | 136 | 59.4 |
| 2026-02 | 172 | 99 | 57.6 |

### Q8.5 Median time from view to purchase (minutes) via window functions  
_1 row(s)_

| median_minutes |
|---|
| 10.4 |

### Q8.6 Most-viewed products that rarely convert (candidates for page optimisation)  
_10 row(s)_

| name | views | purchases | view_to_buy_pct |
|---|---|---|---|
| Speaker C11 | 206 | 21 | 10.19 |
| Top D15 | 471 | 53 | 11.25 |
| Speaker D15 | 201 | 24 | 11.94 |
| ML Handbook A2 | 258 | 31 | 12.02 |
| ML Handbook C10 | 208 | 25 | 12.02 |
| Laptop Pro A2 | 623 | 75 | 12.04 |
| Hoodie C12 | 229 | 28 | 12.23 |
| Laptop Gaming B7 | 541 | 68 | 12.57 |

### Q8.7 Hourly traffic profile  
_24 row(s)_

| hour | sessions |
|---|---|
| 00 | 1091 |
| 01 | 984 |
| 02 | 1063 |
| 03 | 989 |
| 04 | 1037 |
| 05 | 1075 |
| 06 | 1064 |
| 07 | 1078 |


## 09_inventory_supplier.sql

### Q9.1 Current stock per product (lowest 15)  
_15 row(s)_

| product_id | name | stock |
|---|---|---|
| 106 | Novel A1 | -378 |
| 51 | Jeans B6 | -44 |
| 130 | ML Handbook C10 | -27 |
| 46 | Shirt A1 | -16 |
| 14 | Phone Pro D14 | -14 |
| 133 | SQL Guide D13 | -9 |
| 91 | Desk A1 | 14 |
| 102 | Sofa C12 | 16 |

### Q9.2 Days of cover = stock / average daily units sold (last 90 days)  
_15 row(s)_

| name | stock | daily_sales | days_of_cover |
|---|---|---|---|
| Novel A1 | -378 | 3.07 | -123.0 |
| Jeans B6 | -44 | 0.58 | -76.0 |
| ML Handbook C10 | -27 | 0.63 | -43.0 |
| Shirt A1 | -16 | 0.48 | -33.0 |
| SQL Guide D13 | -9 | 0.37 | -25.0 |
| Phone Pro D14 | -14 | 0.8 | -18.0 |
| Hoodie A4 | 109 | 2.79 | 39.0 |
| Mystery C11 | 108 | 2.79 | 39.0 |

### Q9.3 Reorder suggestions: cover less than supplier lead-time + 14 days safety  
_6 row(s)_

| sku | name | supplier | lead_time_days | stock | daily_sales | suggested_order_qty |
|---|---|---|---|---|---|---|
| SKU-0106 | Novel A1 | GreenLeaf Co | 3 | -378 | 3.07 | 430 |
| SKU-0051 | Jeans B6 | Corex Global | 7 | -44 | 0.58 | 56 |
| SKU-0130 | ML Handbook C10 | Keystone Ltd | 9 | -27 | 0.63 | 41 |
| SKU-0014 | Phone Pro D14 | Keystone Ltd | 9 | -14 | 0.8 | 32 |
| SKU-0046 | Shirt A1 | Horizon Distributors | 9 | -16 | 0.48 | 26 |
| SKU-0133 | SQL Guide D13 | Indus Sourcing | 19 | -9 | 0.37 | 21 |

### Q9.4 Supplier scorecard: revenue, rating, return rate  
_12 row(s)_

| supplier | country | lead_time_days | products | revenue | avg_rating | line_return_pct |
|---|---|---|---|---|---|---|
| GreenLeaf Co | India | 3 | 20 | 303742981.0 | 4.31 | 4.89 |
| BlueLine Supply | USA | 10 | 13 | 156718793.0 | 3.73 | 3.94 |
| EverGreen Imports | Germany | 5 | 15 | 135506437.0 | 3.97 | 4.92 |
| Jade Partners | Germany | 3 | 13 | 74964396.0 | 3.98 | 4.93 |
| Corex Global | China | 7 | 13 | 52958920.0 | 3.6 | 5.15 |
| FastTrack Goods | Germany | 16 | 9 | 46804601.0 | 4.42 | 4.21 |
| Keystone Ltd | Germany | 9 | 12 | 42767260.0 | 3.97 | 6.07 |
| Indus Sourcing | China | 19 | 11 | 35007878.0 | 3.96 | 6.04 |

### Q9.5 Inventory ledger reconciliation: purchases - sales + returns + adjustments = stock  
_3 row(s)_

| movement_type | movements | net_units |
|---|---|---|
| ADJUSTMENT | 21 | -162 |
| PURCHASE | 2089 | 48415 |
| SALE | 28733 | -37956 |

### Q9.6 Slow movers: stock held but fewer than 60 units sold in the last 180 days  
_15 row(s)_

| name | stock | sold_180d |
|---|---|---|
| SQL Guide C9 | 81 | 52 |
| Knife Set D15 | 75 | 46 |
| Jacket B7 | 73 | 57 |
| Dumbbells D14 | 73 | 48 |
| Chair C10 | 72 | 58 |
| Laptop Pro C10 | 71 | 39 |
| Knife Set A3 | 71 | 53 |
| Laptop Air B5 | 70 | 52 |

### Q9.7 Gross margin per product, flag low-margin high-volume items  
_10 row(s)_

| product_name | units_sold | revenue | gross_profit | margin_pct |
|---|---|---|---|---|
| Desk D13 | 1881 | 1011700.6 | 193446.79 | 19.1 |
| Hoodie A4 | 100430 | 8369940.26 | 1609996.96 | 19.2 |
| Phone Pro D14 | 5611 | 2307627.6 | 448927.74 | 19.5 |
| Pan A1 | 962 | 108324.58 | 21090.42 | 19.5 |
| Mystery D15 | 16472 | 111936.52 | 21834.68 | 19.5 |
| Phone X C9 | 1605 | 1148469.45 | 226156.2 | 19.7 |
| Chair C10 | 4104 | 3191182.92 | 647769.96 | 20.3 |
| Python Cookbook B7 | 738 | 44127.72 | 8976.78 | 20.3 |

### Q9.8 Price change audit trail  
_12 row(s)_

| product_id | name | old_price | new_price | pct_change |
|---|---|---|---|---|
| 64 | Skirt A4 | 154.31 | 162.03 | 5.0 |
| 72 | Skirt C12 | 105.07 | 110.32 | 5.0 |
| 138 | Resistance Bands A3 | 215.62 | 226.4 | 5.0 |
| 118 | Novel D13 | 17.77 | 18.66 | 5.0 |
| 139 | Treadmill A4 | 11.42 | 11.99 | 5.0 |
| 6 | Phone Pro B6 | 879.03 | 922.98 | 5.0 |
| 99 | Desk C9 | 79.88 | 83.87 | 5.0 |
| 129 | SQL Guide C9 | 50.11 | 52.62 | 5.0 |


## 10_advanced_analytics.sql

### Q10.1 Market basket: top product pairs bought together (self join)  
_15 row(s)_

| product_a | product_b | together |
|---|---|---|
| Resistance Bands A3 | Yoga Mat D13 | 241 |
| Speaker A3 | Resistance Bands A3 | 165 |
| Novel A1 | Resistance Bands A3 | 136 |
| Mystery C11 | Resistance Bands A3 | 136 |
| Speaker A3 | Yoga Mat D13 | 120 |
| Laptop Pro A2 | Resistance Bands A3 | 112 |
| Laptop Gaming B7 | Resistance Bands A3 | 97 |
| Hoodie A4 | Resistance Bands A3 | 97 |

### Q10.2 Lift for pairs: P(A and B) / (P(A) * P(B))  
_10 row(s)_

| product_a | product_b | together | lift |
|---|---|---|---|
| Headphones C10 | Hoodie B8 | 8 | 4.17 |
| Sofa C12 | Stats Primer B8 | 8 | 2.83 |
| Phone X A1 | Hoodie C12 | 8 | 2.61 |
| Earbuds C9 | Stats Primer B8 | 8 | 2.5 |
| Laptop Gaming B7 | Mystery A3 | 9 | 2.43 |
| Phone Pro A2 | Jacket B7 | 11 | 2.36 |
| Laptop Gaming D15 | ML Handbook C10 | 9 | 2.21 |
| Laptop Pro A2 | Saga A4 | 8 | 2.2 |

### Q10.3 ABC classification of products (A = top 80% revenue, B = next 15%, C = last 5%)  
_3 row(s)_

| abc_class | products | revenue |
|---|---|---|
| A | 8 | 607502546.0 |
| B | 32 | 121948534.0 |
| C | 110 | 39593752.0 |

### Q10.4 Year-over-year revenue by month  
_12 row(s)_

| month | year | revenue | prev_year_revenue | yoy_pct |
|---|---|---|---|---|
| 01 | 2025 | 166585.81 | 57640.06 | 189.0 |
| 02 | 2025 | 181898.2 | 63041.0 | 188.5 |
| 03 | 2025 | 194012.32 | 77873.7 | 149.1 |
| 04 | 2025 | 215698.16 | 84695.89 | 154.7 |
| 05 | 2025 | 256523.91 | 71053.2 | 261.0 |
| 06 | 2025 | 207207.62 | 113165.36 | 83.1 |
| 07 | 2025 | 268950.0 | 94762.6 | 183.8 |
| 08 | 2025 | 253947.57 | 132030.62 | 92.3 |

### Q10.5 Daily revenue anomalies: |z-score| > 3 over a trailing 30-day window  
_15 row(s)_

| d | revenue | trailing_avg | z_score |
|---|---|---|---|
| 2024-04-23 | 16013.55 | 2348.37 | 6.3 |
| 2023-08-08 | 9704.67 | 1380.87 | 5.62 |
| 2025-05-30 | 24767.26 | 7605.41 | 5.51 |
| 2024-01-15 | 13807.5 | 2889.29 | 5.3 |
| 2023-05-13 | 5983.81 | 973.97 | 4.85 |
| 2024-10-27 | 13008.65 | 3298.9 | 4.77 |
| 2023-04-22 | 4574.42 | 893.51 | 4.69 |
| 2024-12-11 | 20524.62 | 6778.5 | 4.19 |

### Q10.6 Delivery SLA by carrier (% delivered within 4 days of order)  
_5 row(s)_

| carrier | delivered | avg_days | within_4d_pct |
|---|---|---|---|
| Delhivery | 2599 | 5.56 | 34.8 |
| EcomExpress | 2517 | 5.56 | 34.3 |
| DHL | 2444 | 5.58 | 34.2 |
| BlueDart | 2432 | 5.53 | 34.1 |
| FedEx | 2522 | 5.58 | 33.5 |

### Q10.7 Does review rating relate to return rate? (rating bucket vs. return share)  
_3 row(s)_

| rating_band | products | avg_return_rate_pct |
|---|---|---|
| 3.9-4.3 | 48 | 5.23 |
| 4.3+ | 28 | 4.01 |
| <3.9 | 74 | 4.42 |

### Q10.8 Customer lifetime value by channel and country (ranked)  
_20 row(s)_

| acquisition_channel | country | customers | avg_ltv | channel_rank_in_country |
|---|---|---|---|---|
| organic | India | 477 | 5327.41 | 1 |
| email | India | 145 | 5103.13 | 2 |
| social | India | 245 | 4623.8 | 3 |
| paid_search | India | 339 | 4565.65 | 4 |
| referral | India | 151 | 4538.51 | 5 |
| paid_search | Singapore | 23 | 5828.1 | 1 |
| social | Singapore | 21 | 5665.15 | 2 |
| referral | Singapore | 9 | 5515.34 | 3 |

### Q10.9 Seasonality index: avg revenue per calendar month / overall monthly avg  
_12 row(s)_

| month | avg_revenue | seasonality_index |
|---|---|---|
| 01 | 149382.0 | 0.7 |
| 02 | 151034.0 | 0.71 |
| 03 | 181099.0 | 0.85 |
| 04 | 186035.0 | 0.88 |
| 05 | 212491.0 | 1.0 |
| 06 | 224063.0 | 1.06 |
| 07 | 242748.0 | 1.15 |
| 08 | 288732.0 | 1.36 |

### Q10.10 Promo uplift: orders per day during each promo window vs the 14 days before it  
_8 row(s)_

| code | discount_pct | orders_per_day_during | orders_per_day_before |
|---|---|---|---|
| SUMMER15 | 15.0 | 1.0 | 1.0 |
| SUMMER15B | 15.0 | 4.5 | 3.9 |
| BLACKFRI25 | 25.0 | 4.0 | 2.6 |
| BLACKFRI25B | 25.0 | 8.3 | 10.9 |
| BLACKFRI25C | 25.0 | 25.0 | 20.9 |
| NEWYEAR20 | 20.0 | 2.9 | 4.6 |
| NEWYEAR20B | 20.0 | 7.7 | 10.9 |
| FESTIVE12 | 12.0 | 14.8 | 14.4 |
