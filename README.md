# Retail Analytics: End-to-End Customer Behavior Pipeline
## 📌 Executive Summary
This project provides a comprehensive analysis of customer shopping behavior by building a full data pipeline. I utilized Python for advanced data cleaning and feature engineering, SQL Server for structured data storage and complex business querying, and Power BI for executive-level storytelling.

The Goal: To identify high-value customer segments and provide actionable insights for a retail subscription model.

## 🛠️ The Data Stack
Languages: Python (Pandas, NumPy, SQLAlchemy), SQL (T-SQL)

Database: Microsoft SQL Server

Visualization: Power BI

Statistical Foundation: Descriptive statistics, demographic segmentation, and ratio analysis.

## 🚀 The Pipeline
### 1. Python: Data Engineering & Cleaning
Instead of basic cleaning, I implemented a "Senior" approach to data preparation:

Strategic Imputation: Used category-based median imputation for Review Ratings to preserve data distribution.

Feature Engineering: * Transformed Age into demographic buckets (Gen Z, Millennials, Gen X, Boomers) using pd.cut.

Converted categorical frequency into numerical values (days) to enable quantitative analysis in SQL/Power BI.

Automation: Established a direct connection to SQL Server using SQLAlchemy to automate data ingestion.

### 2. SQL: Business Intelligence & Querying
I moved beyond simple SELECT statements to answer complex business questions:

Customer Lifecycle: Segmented users into 'New', 'Returning', and 'Loyal' using CTEs and CASE logic.

Market Share: Utilized Window Functions (DENSE_RANK) to identify top-performing products within each category.

Conversion Metrics: Calculated subscription conversion rates for repeat buyers using Total Aggregation and Set Theory.

### 3. Power BI: Executive Dashboard
![Dashboard](/Customer%20Behavior.png)
The final output is an interactive dashboard that reveals the "why" behind the numbers:

The Powerhouse Segment: Identified Gen X as the leading revenue driver ($71,883).

Category Leaders: Clothing emerged as the top category by both volume (1,737 sales) and value ($104k).

Opportunity Gap: Visualized a 73% non-subscriber rate, highlighting a massive opportunity for loyalty-program growth.

## 📊 Key Insights & Business Recommendations
-  Conversion: With only 27% of customers subscribed, the business should target the "Loyal" segment (identified in SQL) with a customized promo code.

- Targeted Marketing: Gen X represents the highest lifetime value. Marketing spend should be prioritized toward this group within the Clothing and Footwear categories.

- Shipping Optimization: Since average spend is consistent across shipping types, the company should investigate if "Express" shipping costs are cutting into margins.



