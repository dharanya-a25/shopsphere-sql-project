# Practice Exercises (20)

Write your own SQL first, then compare with `solutions.sql` (same numbering).
Open the DB with `sqlite3 shopsphere.db` (or any SQLite GUI, e.g. DB Browser for SQLite).

## Easy
1. List the 10 most expensive active products with their category name.
2. How many customers signed up in each acquisition channel?
3. Show all orders over 500 that were placed in 2025.
4. Find the average rating of every product that has at least 10 reviews.

## Medium
5. Per country: number of customers, number of buyers, and the buyer percentage.
6. List customers who ordered in 2024 but did **not** order in 2025.
7. For each category, find the product with the highest revenue (ties allowed).
8. Calculate average delivery time (days) per carrier, only for delivered orders.
9. Which promo code produced the most revenue, and what share of total revenue is that?
10. Find customers whose first order was a cancelled order.

## Hard
11. Show the month with the highest revenue in each year.
12. For every customer with 3+ orders, compute the average gap (days) between orders.
13. Find the top 5 product pairs most often bought together **and** both rated 4.0+ on average.
14. Compute a 6-month rolling revenue per category.
15. Identify customers whose most recent order is >25% larger than their personal average order value.
16. Build a "customers at risk" list: bought 4+ times, last order >120 days before the dataset end.

## Expert
17. Compute month-1 retention (customers with an order in the month after their first order) for each first-order month.
18. For each product, find the longest streak of consecutive days with at least one sale.
19. Write a query that flags orders whose total deviates by more than 3 standard deviations from the product-mix expectation for that month (hint: z-score on AOV).
20. Design an index you think would speed up Q8.2 and prove it with `EXPLAIN QUERY PLAN` before and after.
