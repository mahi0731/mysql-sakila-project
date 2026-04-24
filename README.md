# Sakila DVD Rental Database Analysis

SQL project analyzing a DVD rental business using MySQL. Uses CTEs, window functions, stored procedures, and views to answer business questions.

## Database Schema
The Sakila database contains tables for films, actors, customers, rentals, payments, and stores. Dataset: 16 tables, 599 customers, 1000+ films.

## Business Questions Solved

### 1. Top Customers by Spending
Identified top 5 customers who spent the most using `JOIN`, `GROUP BY`, and `ORDER BY`.
**Result:** MARION SNYDER ($221.55), KARL SEAL ($208.58)

### 2. Most Popular Film Categories  
Found top rental categories using multiple `JOIN`s across film, inventory, and rental tables.
**Result:** Sports (1179 rentals), Animation (1166 rentals)
![Category Results](screenshots/q2_categories.png)

### 3. Top Customers Per Store - Window Functions
Used CTE + `DENSE_RANK()` to find top 3 spenders in each store.
![Top Customers](screenshots/q3_top_customers.png)

### 4. Actors Who Frequently Co-Star - Self Join
Self-join on `film_actor` to find actor pairs who appeared in >2 films together.
![Actors Together](screenshots/q4_actors_together.png)

### 5. Month-over-Month Revenue Growth
Calculated revenue trends using `LAG()` window function to compare current vs previous month.
![Revenue Growth](screenshots/q5_revenue_growth.png)

### 6. Stored Procedure: Get Films by Actor
Created `GetFilmsByActor()` procedure with `IN` parameters and tested with PENELOPE GUINESS.
![Procedure Results](screenshots/q6_procedure.png)

### 7. View: Customer Rental Summary
Built `customer_rental_summary` view aggregating total rentals and amount paid per customer.
![View Results](screenshots/q7_view.png)

## Tech Stack
**MySQL 8.0**, **MySQL Workbench**, **SQL**: CTEs, Window Functions, Stored Procedures, Views, Joins

## How to Run
1. Install Sakila DB: `mysql -u root -p < sakila-schema.sql` then `mysql -u root -p sakila < sakila-data.sql`
2. Open `.sql` files in `sql/` folder using MySQL Workbench
3. Execute queries against `sakila` database

## Key Skills Demonstrated
- Advanced Joins & Aggregations
- Window Functions: `LAG()`, `DENSE_RANK()` 
- Common Table Expressions (CTEs)
- Stored Procedures & Views
- Business Problem Solving with SQL