-- RETAIL SALES ANALYSIS 
-- FILE - Setup and Import

CREATE DATABASE IF NOT EXISTS retail_sales_db;
USE retail_sales_db;

CREATE TABLE retail_sales_raw (
    Transaction_id INT PRIMARY KEY,
    Transaction_date VARCHAR(20),
    Customer_id VARCHAR(20),
    Gender VARCHAR(10),
    Age INT,
    Product_category VARCHAR(50),
    Quantity INT,
    Price_per_unit DECIMAL(10,2),
    Total_amount DECIMAL(12,2)
);

-- Import The CSV File 

-- Verify the import
SELECT COUNT(*) AS total_rows FROM retail_sales_raw;

SELECT * FROM retail_sales_raw LIMIT 10;
