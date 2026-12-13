# ShopSphere: E-commerce Analytics SQL Project

A complete, runnable SQL project: relational schema, 150-product catalogue, ~14,000 orders of synthetic data,
88 analytical queries, data-quality tests, and 20 practice exercises. Uses **SQLite** (no server needed) and
only the Python standard library.

## Quick start
```bash
python3 build_db.py        # builds shopsphere.db (about 3 seconds)
python3 run_queries.py     # runs all 88 queries -> reports/query_report.md
python3 run_tests.py       # data-quality checks
sqlite3 shopsphere.db      # explore interactively (or use DB Browser for SQLite)
```
Or run everything: `bash run_all.sh`

## Project layout
| Path | Contents |
|---|---|
| `schema/` | tables, indexes, views, triggers |
| `data/generate_data.py` | deterministic synthetic data generator (seed 42) |
| `queries/01..10_*.sql` | 88 queries, from basic SELECT to cohorts, RFM, funnels, market basket |
| `tests/data_quality.sql` | 15 integrity checks (ERROR and WARN severity) |
| `exercises/` | 20 exercises (easy to expert) and solutions |
| `docs/` | data dictionary, ERD (Mermaid), business definitions |
| `reports/query_report.md` | generated output of every query |

## Query modules
1. Basic SELECT: filters, CASE, dates, pagination
2. Joins: inner/left/anti/self/cross, correlated subqueries
3. Aggregations: KPIs, pivots, HAVING, ROLLUP-style subtotals
4. Window functions: ROW_NUMBER, RANK, LAG, NTILE, running totals, moving averages
5. CTEs and recursion: hierarchies, calendars, gaps-and-islands
6. Cohort retention analysis
7. RFM customer segmentation and Pareto analysis
8. Web funnel: conversion by device and source, abandonment, median time to buy
9. Inventory and suppliers: days of cover, reorder suggestions, supplier scorecards
10. Advanced: market-basket lift, ABC analysis, YoY, z-score anomaly detection, SLA, seasonality

## Things worth noticing
- Triggers keep inventory in sync with sales automatically (see `schema/04_triggers.sql`).
- Some products intentionally go negative in stock (oversold), flagged as a WARN in the tests.
- Revenue is defined once in the `v_valid_orders` view; reuse it instead of redefining it.

## Ideas to extend
- Port to PostgreSQL (`DATE_TRUNC`, `FILTER`, `PERCENTILE_CONT`, `GROUPING SETS` replace the workarounds)
- Add a dbt layer or a Streamlit/Power BI dashboard on top of the views
- Add slowly-changing-dimension history for customers
