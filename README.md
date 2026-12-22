# customer_churn_retention_Analytics
customer churn analysis using postgresql and sql
# Customer Churn & Retention Analytics

## Project Overview
This project analyzes customer churn data using PostgreSQL to identify customer segments associated with higher churn and understand customer retention patterns.

The analysis is based on the IBM Telco Customer Churn dataset containing 7,043 customer records.

## Tools & Technologies
- PostgreSQL
- SQL
- pgAdmin 4
- GitHub

## Project Objectives
- Analyze overall customer churn.
- Identify customer segments with high churn rates.
- Analyze contract types and payment methods.
- Study customer tenure and monthly charges.
- Explore the relationship between additional services and churn.
- Identify business insights to support customer retention.

## SQL Concepts Used
- SELECT, WHERE, GROUP BY, ORDER BY
- Aggregate Functions
- CASE WHEN
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions
- RANK()
- Type Casting

## Key Findings
1. Total customers: 7,043.
2. Churned customers: 1,869.
3. Retained customers: 5,174.
4. Overall churn rate: 26.54%.
5. Month-to-month contract customers have a 42.71% churn rate.
6. Electronic Check users have a 45.29% churn rate.
7. Fiber Optic customers have a 41.9% churn rate.
8. Customers with 0–12 months of tenure have the highest churn rate at 47.44%.
9. Customers using both Online Security and Tech Support have a 9.01% churn rate.

## Business Recommendations
- Focus on retaining customers during their first 12 months.
- Investigate the high churn rate among month-to-month customers.
- Study customer experience among Electronic Check users.
- Investigate service-related issues among Fiber Optic customers.
- Explore retention programs for customers without Online Security and Tech Support.

## Project Files
- `Customer_Churn_Analysis.sql` – SQL queries and analysis.

## Conclusion
This project demonstrates practical SQL skills through customer churn analysis and business insight generation. The findings can help identify customer segments that may benefit from targeted retention strategies.
