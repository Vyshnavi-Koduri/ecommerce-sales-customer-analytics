# E-Commerce Sales & Customer Analytics

## Project Overview
An SQL-based data analytics project using MySQL to analyze e-commerce sales, customer purchasing behaviour, product performance, inventory levels and order trends.

## Tools & Technologies
- MySQL
- MySQL Workbench
- SQL

## Database Structure

The project contains five relational tables:

1. **Customers** – Customer information and locations.
2. **Categories** – Product category details.
3. **Products** – Product prices, categories and stock.
4. **Orders** – Order dates, statuses and payment methods.
5. **Order Items** – Products purchased, quantities and unit prices.

## Business Questions & Analysis

- What is the total revenue generated?
- Which product category generates the highest revenue?
- Which city contributes the most revenue?
- Who are the highest-spending customers?
- Which products sell the most?
- Which month generates the highest revenue?
- Which payment method generates the most revenue?
- What percentage of orders are delivered, cancelled and returned?
- Which products require restocking?
- What is the average order value?

## Key Project Findings

| Metric | Finding |
|---|---:|
| Total customers | 15 |
| Total orders | 30 |
| Total order items | 58 |
| Total revenue across all order statuses | ₹3,68,472 |
| Average order value | ₹12,282.40 |
| Highest-revenue category | Electronics |
| Electronics revenue | ₹2,98,388 |
| Highest-revenue city | Hyderabad |
| Hyderabad revenue | ₹1,57,083 |
| Top-selling product | Milton |
| Milton units sold | 5 |
| Delivered orders | 20 |
| Delivery rate | 66.67% |
| Low-stock products | 6 |
| Total inventory value | ₹26,82,813 |

## SQL Concepts Used

- SELECT, WHERE and ORDER BY
- GROUP BY and HAVING
- Aggregate functions: COUNT, SUM, AVG, MIN and MAX
- INNER JOIN and LEFT JOIN
- CASE WHEN statements
- Subqueries
- Date functions and DATE_FORMAT
- Data validation and business analysis

## Project Files

- `ecommerce_analytics.sql` – SQL database creation, data insertion, validation and analysis queries.

## Conclusion

This project demonstrates the application of SQL to solve practical business problems through sales analysis, customer analytics, inventory monitoring and order performance evaluation.