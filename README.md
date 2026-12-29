# Week 3 — Business Data Analysis Using SQL

## Project overview
A beginner-friendly SQL project using two related tables — `customers` and `sales` — to practise core business data analysis queries.

**Important:** All customer and sales records are fictional sample data created for this learning exercise. No real customer information is included. Currency is INR (₹).

## Files
- `business_data_analysis.sql` — table creation, sample inserts, SELECT, WHERE, ORDER BY, GROUP BY and JOIN queries.
- `business_insights.md` — short summary of the results and business interpretation.

## How to run
### MySQL
1. Open MySQL Workbench or another MySQL client and connect to your local MySQL server.
2. Open `business_data_analysis.sql`.
3. Execute the complete script.
4. Review the result grids for each SELECT query.

### SQLite alternative
The script also runs in SQLite. Open a SQLite-compatible editor (for example, DB Browser for SQLite), create a database, open the SQL file in the SQL editor and execute it.

## Concepts demonstrated
- `CREATE TABLE` and primary/foreign keys
- `INSERT INTO`
- `SELECT` and calculated columns
- `WHERE` filtering
- `ORDER BY` sorting
- `GROUP BY` with `COUNT` and `SUM`
- `INNER JOIN`
- A bonus customer-level revenue aggregation

## Business questions explored
1. What does each sales record contain, and what is its revenue?
2. Which electronics transactions generated more than ₹3,000?
3. Which individual sales had the highest revenue?
4. How much revenue did each product category generate?
5. Which cities and customers generated the most revenue?
