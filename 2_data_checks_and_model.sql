-- RETAIL SALES ANALYSIS 
-- FILE - Data Checks And Model

USE retail_sales_db;

-- A. DATA QUALITY CHECKS

-- A1. Count Total rows
SELECT COUNT(*) AS total_rows
FROM retail_sales_raw;

-- A2. Missing values in important columns
SELECT
    SUM(Transaction_id IS NULL) AS missing_transaction_id,
    SUM(Transaction_date IS NULL) AS missing_date,
    SUM(Customer_id IS NULL OR TRIM(Customer_id) = '') AS missing_customer_id,
    SUM(Gender IS NULL OR TRIM(Gender) = '') AS missing_gender,
    SUM(Age IS NULL) AS missing_age,
    SUM(Product_category IS NULL OR TRIM(Product_category) = '') AS missing_category,
    SUM(Quantity IS NULL) AS missing_quantity,
    SUM(Price_per_unit IS NULL) AS missing_price,
    SUM(Total_amount IS NULL) AS missing_total
FROM retail_sales_raw;

-- A3. Duplicate transaction IDs (expect no rows)
SELECT Transaction_id, COUNT(*) AS duplicate_count
FROM retail_sales_raw
GROUP BY Transaction_id
HAVING COUNT(*) > 1;

-- A4. Check invalid values
SELECT *
FROM retail_sales_raw
WHERE Age <= 0
   OR Quantity <= 0
   OR Price_per_unit < 0
   OR Total_amount < 0;

-- A5. Check whether total amount matches quantity * price per unit
SELECT *
FROM retail_sales_raw
WHERE Total_amount <> Quantity * Price_per_unit;

-- A6. Check distinct categories and genders
SELECT DISTINCT Product_category
FROM retail_sales_raw
ORDER BY Product_category;

SELECT DISTINCT Gender
FROM retail_sales_raw
ORDER BY Gender;

-- B. CREATE A SIMPLE RELATIONAL MODEL
-- One customer can be linked to sales.
-- One product category can be linked to many sales.

DROP TABLE IF EXISTS sales;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id VARCHAR(20) PRIMARY KEY,
    gender VARCHAR(10),
    age INT
) ENGINE = InnoDB;

CREATE TABLE product_categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE
) ENGINE = InnoDB;

CREATE TABLE sales (
    transaction_id INT PRIMARY KEY,
    sale_date DATE NOT NULL,
    customer_id VARCHAR(20) NOT NULL,
    category_id INT NOT NULL,
    quantity INT NOT NULL,
    price_per_unit DECIMAL(10,2) NOT NULL,
    total_amount DECIMAL(12,2) NOT NULL,
    CONSTRAINT fk_sales_customer
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT fk_sales_category
        FOREIGN KEY (category_id) REFERENCES product_categories(category_id)
) ENGINE = InnoDB;

-- C. LOAD DIMENSION TABLES

INSERT INTO customers (customer_id, gender, age)
SELECT DISTINCT
    Customer_id,
    Gender,
    Age
FROM retail_sales_raw
WHERE Customer_id IS NOT NULL
  AND TRIM(Customer_id) <> '';

INSERT INTO product_categories (category_name)
SELECT DISTINCT TRIM(Product_category)
FROM retail_sales_raw
WHERE Product_category IS NOT NULL
  AND TRIM(Product_category) <> '';

-- D. LOAD THE SALES FACT TABLE


INSERT INTO sales (
    transaction_id,
    sale_date,
    customer_id,
    category_id,
    quantity,
    price_per_unit,
    total_amount
)
SELECT
    r.Transaction_id,
    STR_TO_DATE(r.Transaction_date, '%d-%m-%Y'),
    r.Customer_id,
    c.category_id,
    r.Quantity,
    r.Price_per_unit,
    r.Total_amount
FROM retail_sales_raw AS r
INNER JOIN product_categories AS c
    ON TRIM(r.Product_category) = c.category_name;


-- E. FINAL VALIDATION

SELECT
    (SELECT COUNT(*) FROM retail_sales_raw) AS raw_rows,
    (SELECT COUNT(*) FROM sales) AS sales_rows,
    (SELECT COUNT(*) FROM customers) AS customer_rows,
    (SELECT COUNT(*) FROM product_categories) AS category_rows;

-- Output = 1,000 raw rows, 1,000 sales rows,
-- 1,000 customers and 3 product categories.
