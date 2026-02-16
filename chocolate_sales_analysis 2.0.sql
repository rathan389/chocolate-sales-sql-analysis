-- ============================================
-- CHOCOLATE SALES ANALYSIS - SQL PROJECT
-- ============================================
-- Author: Reddy
-- Date: February 2026
-- Dataset: Kaggle - Chocolate Sales Dataset
-- Tools: MySQL, DBeaver
-- ============================================


-- ============================================
-- PART 1: DATABASE SETUP
-- ============================================

-- Create database
CREATE DATABASE IF NOT EXISTS chocolate_sales_db;

-- Use the database
USE chocolate_sales_db;

-- Create table structure
CREATE TABLE IF NOT EXISTS sales (
    sales_person VARCHAR(100),
    country VARCHAR(50),
    product VARCHAR(150),
    sale_date VARCHAR(50),
    amount VARCHAR(50),
    boxes_shipped VARCHAR(50)
);

-- Note: Data was imported via DBeaver CSV Import Wizard


-- ============================================
-- PART 2: DATA VERIFICATION
-- ============================================

-- 2.1 Check total records imported
SELECT COUNT(*) AS total_records FROM sales;

-- 2.2 Preview first 10 rows
SELECT * FROM sales LIMIT 10;

-- 2.3 Check for NULL values
SELECT 
    SUM(CASE WHEN sales_person IS NULL OR sales_person = '' THEN 1 ELSE 0 END) AS null_salesperson,
    SUM(CASE WHEN country IS NULL OR country = '' THEN 1 ELSE 0 END) AS null_country,
    SUM(CASE WHEN product IS NULL OR product = '' THEN 1 ELSE 0 END) AS null_product,
    SUM(CASE WHEN sale_date IS NULL OR sale_date = '' THEN 1 ELSE 0 END) AS null_date,
    SUM(CASE WHEN amount IS NULL OR amount = '' THEN 1 ELSE 0 END) AS null_amount,
    SUM(CASE WHEN boxes_shipped IS NULL OR boxes_shipped = '' THEN 1 ELSE 0 END) AS null_boxes
FROM sales;

-- 2.4 Check unique values count
SELECT 
    COUNT(DISTINCT sales_person) AS unique_salespeople,
    COUNT(DISTINCT country) AS unique_countries,
    COUNT(DISTINCT product) AS unique_products
FROM sales;


-- ============================================
-- PART 3: EXPLORATORY DATA ANALYSIS (EDA)
-- ============================================

-- 3.1 Overall Business Summary
SELECT 
    COUNT(*) AS total_transactions,
    COUNT(DISTINCT sales_person) AS total_salespeople,
    COUNT(DISTINCT country) AS total_countries,
    COUNT(DISTINCT product) AS total_products,
    SUM(CAST(amount AS DECIMAL(10,2))) AS total_revenue,
    SUM(CAST(boxes_shipped AS UNSIGNED)) AS total_boxes_shipped,
    ROUND(AVG(CAST(amount AS DECIMAL(10,2))), 2) AS avg_transaction_value,
    ROUND(AVG(CAST(boxes_shipped AS UNSIGNED)), 2) AS avg_boxes_per_transaction
FROM sales;

-- 3.2 Revenue by Country
SELECT 
    country,
    COUNT(*) AS num_transactions,
    SUM(CAST(amount AS DECIMAL(10,2))) AS total_revenue,
    SUM(CAST(boxes_shipped AS UNSIGNED)) AS total_boxes,
    ROUND(AVG(CAST(amount AS DECIMAL(10,2))), 2) AS avg_sale_value
FROM sales
GROUP BY country
ORDER BY total_revenue DESC;

-- 3.3 Top 10 Sales People by Revenue
SELECT 
    sales_person,
    COUNT(*) AS num_sales,
    SUM(CAST(amount AS DECIMAL(10,2))) AS total_revenue,
    SUM(CAST(boxes_shipped AS UNSIGNED)) AS total_boxes,
    ROUND(AVG(CAST(amount AS DECIMAL(10,2))), 2) AS avg_sale_value
FROM sales
GROUP BY sales_person
ORDER BY total_revenue DESC
LIMIT 10;

-- 3.4 Top 10 Products by Revenue
SELECT 
    product,
    COUNT(*) AS times_sold,
    SUM(CAST(amount AS DECIMAL(10,2))) AS total_revenue,
    SUM(CAST(boxes_shipped AS UNSIGNED)) AS total_boxes,
    ROUND(AVG(CAST(amount AS DECIMAL(10,2))), 2) AS avg_price
FROM sales
GROUP BY product
ORDER BY total_revenue DESC
LIMIT 10;

-- 3.5 Bottom 5 Products (Lowest Revenue)
SELECT 
    product,
    COUNT(*) AS times_sold,
    SUM(CAST(amount AS DECIMAL(10,2))) AS total_revenue,
    SUM(CAST(boxes_shipped AS UNSIGNED)) AS total_boxes
FROM sales
GROUP BY product
ORDER BY total_revenue ASC
LIMIT 5;


-- ============================================
-- PART 4: TIME-BASED ANALYSIS
-- ============================================

-- 4.1 Yearly Sales Trend
SELECT 
    LEFT(sale_date, 4) AS year,
    COUNT(*) AS num_transactions,
    SUM(CAST(amount AS DECIMAL(10,2))) AS yearly_revenue,
    SUM(CAST(boxes_shipped AS UNSIGNED)) AS yearly_boxes
FROM sales
GROUP BY LEFT(sale_date, 4)
ORDER BY year;

-- 4.2 Monthly Sales Trend
SELECT 
    LEFT(sale_date, 7) AS month,
    COUNT(*) AS num_transactions,
    SUM(CAST(amount AS DECIMAL(10,2))) AS monthly_revenue,
    SUM(CAST(boxes_shipped AS UNSIGNED)) AS monthly_boxes
FROM sales
GROUP BY LEFT(sale_date, 7)
ORDER BY month;

-- 4.3 Year-over-Year Growth Analysis
WITH yearly_sales AS (
    SELECT 
        LEFT(sale_date, 4) AS year,
        SUM(CAST(amount AS DECIMAL(10,2))) AS total_revenue
    FROM sales
    GROUP BY LEFT(sale_date, 4)
)
SELECT 
    year,
    total_revenue,
    LAG(total_revenue) OVER(ORDER BY year) AS prev_year_revenue,
    ROUND(
        (total_revenue - LAG(total_revenue) OVER(ORDER BY year)) / 
        LAG(total_revenue) OVER(ORDER BY year) * 100, 
        2
    ) AS yoy_growth_pct
FROM yearly_sales
ORDER BY year;


-- ============================================
-- PART 5: SALESPERSON PERFORMANCE ANALYSIS
-- ============================================

-- 5.1 Salesperson Performance Ranking
SELECT 
    sales_person,
    SUM(CAST(amount AS DECIMAL(10,2))) AS total_revenue,
    RANK() OVER(ORDER BY SUM(CAST(amount AS DECIMAL(10,2))) DESC) AS revenue_rank
FROM sales
GROUP BY sales_person
ORDER BY revenue_rank;

-- 5.2 Each Salesperson's Contribution Percentage
SELECT 
    sales_person,
    SUM(CAST(amount AS DECIMAL(10,2))) AS total_sales,
    ROUND(
        SUM(CAST(amount AS DECIMAL(10,2))) * 100.0 / 
        (SELECT SUM(CAST(amount AS DECIMAL(10,2))) FROM sales), 
        2
    ) AS contribution_pct
FROM sales
GROUP BY sales_person
ORDER BY total_sales DESC;

-- 5.3 Best Salesperson in Each Country
SELECT country, sales_person, total_revenue
FROM (
    SELECT 
        country,
        sales_person,
        SUM(CAST(amount AS DECIMAL(10,2))) AS total_revenue,
        RANK() OVER(PARTITION BY country ORDER BY SUM(CAST(amount AS DECIMAL(10,2))) DESC) AS rank_num
    FROM sales
    GROUP BY country, sales_person
) ranked
WHERE rank_num = 1
ORDER BY total_revenue DESC;

-- 5.4 Salesperson Performance by Country
SELECT 
    sales_person,
    country,
    COUNT(*) AS num_transactions,
    SUM(CAST(amount AS DECIMAL(10,2))) AS total_revenue
FROM sales
GROUP BY sales_person, country
ORDER BY sales_person, total_revenue DESC;


-- ============================================
-- PART 6: PRODUCT ANALYSIS
-- ============================================

-- 6.1 Product Performance Summary
SELECT 
    product,
    COUNT(*) AS times_sold,
    SUM(CAST(amount AS DECIMAL(10,2))) AS total_revenue,
    SUM(CAST(boxes_shipped AS UNSIGNED)) AS total_boxes,
    ROUND(SUM(CAST(amount AS DECIMAL(10,2))) / SUM(CAST(boxes_shipped AS UNSIGNED)), 2) AS revenue_per_box
FROM sales
GROUP BY product
ORDER BY total_revenue DESC;

-- 6.2 Product Performance by Country
SELECT 
    country,
    product,
    SUM(CAST(amount AS DECIMAL(10,2))) AS total_revenue,
    SUM(CAST(boxes_shipped AS UNSIGNED)) AS total_boxes
FROM sales
GROUP BY country, product
ORDER BY country, total_revenue DESC;

-- 6.3 Best Selling Product in Each Country
SELECT country, product, total_revenue
FROM (
    SELECT 
        country,
        product,
        SUM(CAST(amount AS DECIMAL(10,2))) AS total_revenue,
        RANK() OVER(PARTITION BY country ORDER BY SUM(CAST(amount AS DECIMAL(10,2))) DESC) AS rank_num
    FROM sales
    GROUP BY country, product
) ranked
WHERE rank_num = 1
ORDER BY total_revenue DESC;


-- ============================================
-- PART 7: COUNTRY ANALYSIS
-- ============================================

-- 7.1 Country Performance Comparison
SELECT 
    country,
    COUNT(*) AS total_transactions,
    SUM(CAST(amount AS DECIMAL(10,2))) AS total_revenue,
    SUM(CAST(boxes_shipped AS UNSIGNED)) AS total_boxes,
    ROUND(AVG(CAST(amount AS DECIMAL(10,2))), 2) AS avg_order_value,
    COUNT(DISTINCT sales_person) AS num_salespeople,
    COUNT(DISTINCT product) AS num_products_sold
FROM sales
GROUP BY country
ORDER BY total_revenue DESC;

-- 7.2 Country Market Share
SELECT 
    country,
    SUM(CAST(amount AS DECIMAL(10,2))) AS total_revenue,
    ROUND(
        SUM(CAST(amount AS DECIMAL(10,2))) * 100.0 / 
        (SELECT SUM(CAST(amount AS DECIMAL(10,2))) FROM sales), 
        2
    ) AS market_share_pct
FROM sales
GROUP BY country
ORDER BY total_revenue DESC;


-- ============================================
-- PART 8: ADVANCED ANALYSIS
-- ============================================

-- 8.1 Running Total of Sales
SELECT 
    sale_date,
    CAST(amount AS DECIMAL(10,2)) AS daily_amount,
    SUM(CAST(amount AS DECIMAL(10,2))) OVER(ORDER BY sale_date) AS running_total
FROM sales
ORDER BY sale_date
LIMIT 50;

-- 8.2 Moving Average (7-day)
SELECT 
    sale_date,
    CAST(amount AS DECIMAL(10,2)) AS amount,
    ROUND(AVG(CAST(amount AS DECIMAL(10,2))) OVER(
        ORDER BY sale_date 
        ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
    ), 2) AS moving_avg_7day
FROM sales
ORDER BY sale_date
LIMIT 50;

-- 8.3 Cumulative Revenue by Salesperson
SELECT 
    sales_person,
    sale_date,
    CAST(amount AS DECIMAL(10,2)) AS amount,
    SUM(CAST(amount AS DECIMAL(10,2))) OVER(
        PARTITION BY sales_person 
        ORDER BY sale_date
    ) AS cumulative_revenue
FROM sales
ORDER BY sales_person, sale_date;

-- 8.4 Top 3 Products per Country
SELECT country, product, total_revenue, product_rank
FROM (
    SELECT 
        country,
        product,
        SUM(CAST(amount AS DECIMAL(10,2))) AS total_revenue,
        RANK() OVER(PARTITION BY country ORDER BY SUM(CAST(amount AS DECIMAL(10,2))) DESC) AS product_rank
    FROM sales
    GROUP BY country, product
) ranked
WHERE product_rank <= 3
ORDER BY country, product_rank;


-- ============================================
-- PART 9: BUSINESS INSIGHTS QUERIES
-- ============================================

-- 9.1 High-Value Transactions (Above Average)
SELECT *
FROM sales
WHERE CAST(amount AS DECIMAL(10,2)) > (
    SELECT AVG(CAST(amount AS DECIMAL(10,2))) FROM sales
)
ORDER BY CAST(amount AS DECIMAL(10,2)) DESC
LIMIT 20;

-- 9.2 Salesperson Efficiency (Revenue per Transaction)
SELECT 
    sales_person,
    COUNT(*) AS num_transactions,
    SUM(CAST(amount AS DECIMAL(10,2))) AS total_revenue,
    ROUND(SUM(CAST(amount AS DECIMAL(10,2))) / COUNT(*), 2) AS revenue_per_transaction
FROM sales
GROUP BY sales_person
ORDER BY revenue_per_transaction DESC;

-- 9.3 Product Popularity vs Revenue Analysis
SELECT 
    product,
    COUNT(*) AS times_sold,
    SUM(CAST(amount AS DECIMAL(10,2))) AS total_revenue,
    RANK() OVER(ORDER BY COUNT(*) DESC) AS popularity_rank,
    RANK() OVER(ORDER BY SUM(CAST(amount AS DECIMAL(10,2))) DESC) AS revenue_rank
FROM sales
GROUP BY product
ORDER BY times_sold DESC;


-- ============================================
-- END OF ANALYSIS
-- ============================================
