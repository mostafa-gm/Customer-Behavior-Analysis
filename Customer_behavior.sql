/*
===============================================================================
Project: Customer Shopping Behavior Analysis
Description: This script performs exploratory data analysis (EDA) and 
             business intelligence reporting on customer shopping behavior.
===============================================================================
*/


-- 1. DATABASE SETUP
USE master;
GO

-- Safely recreate the database to ensure a clean environment
IF DB_ID('DataWarehouseAnalytics') IS NOT NULL
    ALTER DATABASE customer_behavior
    SET SINGLE_USER WITH ROLLBACK IMMEDIATE
    DROP DATABASE customer_behavior;
GO

CREATE DATABASE customer_behavior;
GO

USE customer_behavior;
GO

-- Quick check of the data imported via Python
SELECT TOP 10 * FROM customers;

-- ===========================================================================
-- PART 1: SALES & REVENUE ANALYSIS
-- ===========================================================================

-- Q1: Total Revenue by Gender
-- Business Insight: Identify the primary target demographic for marketing spend.
SELECT 
    gender, 
    SUM(purchase_amount) AS total_revenue
FROM customers
GROUP BY gender 
ORDER BY total_revenue DESC;




-- Q2: High-Value Discount Shoppers
-- Business Insight: Identify customers who respond well to discounts but still spend above average.
SELECT 
    customer_id, 
    purchase_amount
FROM customers
WHERE discount_applied = 'Yes'
AND purchase_amount > (SELECT AVG(purchase_amount) FROM customers);




-- Q3: Top 5 Highest Rated Products
-- Business Insight: Quality control – find which items lead to the highest customer satisfaction.
SELECT TOP 5 
    item_purchased, 
    ROUND(AVG(review_rating), 2) AS average_rating
FROM customers 
GROUP BY item_purchased
ORDER BY average_rating DESC;





-- ===========================================================================
-- PART 2: SHIPPING & SUBSCRIPTION IMPACT
-- ===========================================================================

-- Q4: Logistics Cost/Value Comparison
-- Business Insight: Does shipping speed correlate with higher spending?
SELECT 
    shipping_type, 
    ROUND(AVG(CAST(purchase_amount AS FLOAT)), 2) AS average_amount
FROM customers
WHERE shipping_type IN ('express', 'standard')
GROUP BY shipping_type
ORDER BY average_amount DESC;




-- Q5: Subscription ROI Analysis
-- Business Insight: Analyze if the subscription model increases customer Lifetime Value (LTV).
SELECT 
    subscription_status,
    COUNT(customer_id) AS num_customers,
    SUM(purchase_amount) AS total_revenue, 
    ROUND(AVG(CAST(purchase_amount AS FLOAT)), 2) AS average_revenue
FROM customers 
GROUP BY subscription_status;




-- ===========================================================================
-- PART 3: PROMOTIONS & SEGMENTATION
-- ===========================================================================

-- Q6: Discount Sensitivity by Product
-- Business Insight: Identify which products are most often bought on sale.
SELECT TOP 5 
    item_purchased,
    AVG(CASE WHEN discount_applied = 'Yes' THEN 1.0 ELSE 0.0 END) * 100 AS discount_percentage
FROM customers
GROUP BY item_purchased
ORDER BY discount_percentage DESC;




-- Q7: Customer Lifecycle Segmentation
-- Business Insight: Classify the customer base into retention buckets.
WITH customer_segmentation AS (
    SELECT 
        CASE 
            WHEN previous_purchases = 1 THEN 'New'
            WHEN previous_purchases BETWEEN 2 AND 10 THEN 'Returning'
            ELSE 'Loyal' 
        END AS segmentation
    FROM customers
)
SELECT 
    segmentation, 
    COUNT(*) AS counts 
FROM customer_segmentation
GROUP BY segmentation
ORDER BY counts DESC;




-- Q8: Market Share within Categories (Window Function)
-- Business Insight: Find the "Hero Products" for each specific category.
WITH item_counts AS (
    SELECT 
        category, 
        item_purchased, 
        ROW_NUMBER() OVER(PARTITION BY category ORDER BY COUNT(*) DESC) AS item_rank
    FROM customers
    GROUP BY category, item_purchased
)
SELECT category, item_purchased, item_rank
FROM item_counts 
WHERE item_rank <= 3;





-- Q9: Subscription Conversion Rate for Repeat Buyers (>5 purchases)
-- Using a window function is good, but let's make it cleaner.
SELECT 
    subscription_status, 
    COUNT(*) AS group_count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER(), 2) AS conversion_percentage
FROM customers 
WHERE previous_purchases > 5
GROUP BY subscription_status;





-- Q10: Revenue by Age Demographic (Engineered in Python)
-- Business Insight: See which generational group contributes most to the bottom line.
SELECT 
    age_groups, 
    SUM(purchase_amount) AS total_revenue
FROM customers
GROUP BY age_groups
ORDER BY total_revenue DESC;
