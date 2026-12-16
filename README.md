# Retail Sales Analysis Using MySQL

## Project Overview

This project analyses retail transaction data using MySQL. It focuses on overall sales performance, product category revenue, monthly sales trends, and customer demographics.

The analysis is based on a retail sales dataset containing 1,000 transactions.

## Dataset

**Source:** [Retail Sales Dataset - Kaggle](https://www.kaggle.com/datasets/mohammadtalib786/retail-sales-dataset)

The dataset contains the following fields:

- Transaction ID
- Date
- Customer ID
- Gender
- Age
- Product Category
- Quantity
- Price per Unit
- Total Amount

## Tools Used

- MySQL 8.0+
- MySQL Workbench
- SQL

## Database Structure

The project uses a raw table and three related tables:

| Table | Description |
|---|---|
| `retail_sales_raw` | Stores the imported CSV data |
| `customers` | Stores customer ID, gender, and age |
| `product_categories` | Stores the product category names |
| `sales` | Stores transaction details and links to customers and categories |

The `sales` table uses foreign keys to connect each transaction to its customer and product category.

## Project Workflow

1. Create the `retail_sales_db` database and the `retail_sales_raw` table.
2. Import the Kaggle CSV data into `retail_sales_raw`.
3. Check the data for missing values, duplicate transaction IDs, invalid values, and inconsistencies in transaction amounts.
4. Create the customer, product category, and sales tables.
5. Populate the related tables from the raw data.
6. Run SQL queries to analyse sales performance and customer demographics.

## SQL Files

| File | Purpose |
|---|---|
| `00_setup_and_import.sql` | Creates the database and raw import table |
| `01_data_checks_and_model.sql` | Performs data checks, creates the relational tables, and loads the data |
| `02_analysis_queries.sql` | Contains the sales analysis queries |

## Business Questions

The analysis addresses the following questions:

1. What product categories are present in the dataset?
2. What transactions occurred between January and June 2023?
3. Are there missing values in important transaction fields?
4. What are the overall sales KPIs, including transaction count, unique customers, total revenue, and average transaction value?
5. How do revenue, units sold, and average transaction value vary by product category?
6. How does revenue vary by month?
7. How does sales performance differ by gender?
8. How does sales performance vary across age groups?
9. What are the highest and lowest transaction amounts in each product category?
10. What are the five highest-value transactions?
11. What percentage of total revenue does each product category contribute?
12. Which transactions have an amount above the overall average transaction amount?

## SQL Concepts Used

- `SELECT` and `DISTINCT`
- `WHERE`, `BETWEEN`, and `IS NULL`
- Aggregate functions: `COUNT`, `SUM`, `AVG`, `MIN`, and `MAX`
- `GROUP BY` and `ORDER BY`
- `INNER JOIN`
- `CASE` expressions
- Subqueries
- Date functions: `YEAR`, `MONTH`, and `STR_TO_DATE`
- Primary keys and foreign keys
- Data quality checks

## Dataset Scope

Each Customer ID appears once in the supplied dataset. The data can be used to compare transaction values and customer demographics, but it does not support analysis of repeat purchases or customer retention.

The findings describe this dataset and should not be treated as conclusions about the retail industry as a whole.

## Repository Structure

```text
Retail-Sales-Analysis-MySQL/
├── data/
│   └── retail_sales_dataset.csv
├── sql/
│   ├── 00_setup_and_import.sql
│   ├── 01_data_checks_and_model.sql
│   └── 02_analysis_queries.sql
└── README.md
```
