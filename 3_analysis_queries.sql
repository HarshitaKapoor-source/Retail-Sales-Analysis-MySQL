-- RETAIL SALES ANALYSIS 
-- FILE - Analysis Queries

USE retail_sales_db;

-- Q1. List unique product categories
SELECT DISTINCT category_name
FROM product_categories
ORDER BY category_name;

-- Q2. Transactions within a date range
SELECT *
FROM sales
WHERE sale_date BETWEEN '2023-01-01' AND '2023-06-30'
ORDER BY sale_date;

-- Q3. Data Quality Check: Missing Values 
SELECT *
FROM retail_sales_raw
WHERE Customer_id IS NULL
   OR Transaction_date IS NULL
   OR Total_amount IS NULL;
   
-- Q4. Overall sales KPIs
SELECT
    COUNT(*) AS total_transactions,
    COUNT(DISTINCT customer_id) AS unique_customers,
    SUM(total_amount) AS total_revenue,
    AVG(total_amount) AS average_transaction_value,
    MIN(total_amount) AS minimum_transaction,
    MAX(total_amount) AS maximum_transaction
FROM sales;

-- Q5. Revenue and quantity by product category
SELECT
    pc.category_name,
    SUM(s.total_amount) AS total_revenue,
    SUM(s.quantity) AS units_sold,
    AVG(s.total_amount) AS average_transaction_value
FROM sales AS s
INNER JOIN product_categories AS pc
    ON s.category_id = pc.category_id
GROUP BY pc.category_name
ORDER BY total_revenue DESC;

-- Q6. Monthly revenue
SELECT
    YEAR(sale_date) AS sale_year,
    MONTH(sale_date) AS sale_month,
    SUM(total_amount) AS monthly_revenue
FROM sales
GROUP BY YEAR(sale_date), MONTH(sale_date)
ORDER BY sale_year, sale_month;

-- Q7. Gender-wise sales performance
SELECT
    c.gender,
    COUNT(s.transaction_id) AS transactions,
    SUM(s.total_amount) AS total_revenue,
    AVG(s.total_amount) AS average_transaction_value
FROM customers AS c
INNER JOIN sales AS s
    ON c.customer_id = s.customer_id
GROUP BY c.gender
ORDER BY total_revenue DESC;

-- Q8. Age group analysis
SELECT
    CASE
        WHEN c.age < 20 THEN 'Under 20'
        WHEN c.age BETWEEN 20 AND 29 THEN '20-29'
        WHEN c.age BETWEEN 30 AND 39 THEN '30-39'
        WHEN c.age BETWEEN 40 AND 49 THEN '40-49'
        ELSE '50 and above'
    END AS age_group,
    COUNT(s.transaction_id) AS transactions,
    SUM(s.total_amount) AS total_revenue
FROM customers AS c
INNER JOIN sales AS s
    ON c.customer_id = s.customer_id
GROUP BY age_group
ORDER BY total_revenue DESC;

-- Q9. Highest and lowest transaction by category
SELECT
    pc.category_name,
    MAX(s.total_amount) AS highest_transaction,
    MIN(s.total_amount) AS lowest_transaction
FROM sales AS s
INNER JOIN product_categories AS pc
    ON s.category_id = pc.category_id
GROUP BY pc.category_name;

-- Q10. Top 5 transactions by amount
SELECT
    transaction_id,
    sale_date,
    total_amount
FROM sales
ORDER BY total_amount DESC
LIMIT 5;

-- Q11. Revenue contribution by category
SELECT
    pc.category_name,
    SUM(s.total_amount) AS category_revenue,
    ROUND(
        SUM(s.total_amount) * 100.0 /
        (SELECT SUM(total_amount) FROM sales),
        2
    ) AS revenue_share_pct
FROM sales AS s
INNER JOIN product_categories AS pc
    ON s.category_id = pc.category_id
GROUP BY pc.category_name
ORDER BY category_revenue DESC;

-- Q12. Customers whose transaction amount is above the overall average
SELECT
    s.transaction_id,
    s.customer_id,
    s.total_amount
FROM sales AS s
WHERE s.total_amount > (
    SELECT AVG(total_amount)
    FROM sales
)
ORDER BY s.total_amount DESC;
