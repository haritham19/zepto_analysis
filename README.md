# zepto_analysis
This is a complete, real-world data analyst portfolio project based on an e-commerce inventory dataset scraped from Zepto — one of India’s fastest-growing quick-commerce startups. This project simulates real analyst workflows, from raw data exploration to business-focused data analysis.

*..Set up a messy, real-world e-commerce inventory database
*..Perform Exploratory Data Analysis (EDA) to explore product categories, availability, and pricing inconsistencies.
*..Implement Data Cleaning to handle null values, remove invalid entries, and convert pricing from paise to rupees.
*..Write business-driven SQL queries to derive insights around pricing, inventory, stock availability, revenue and more.
**PROJECT WORKFLOW**
Zepto Data Analysis using SQL (SSMS)
📌 Project Overview

This project focuses on analyzing Zepto product inventory data using SQL in Microsoft SQL Server Management Studio (SSMS).
The objective is to clean the dataset, handle pricing inconsistencies, and extract meaningful business insights related to pricing, discounts, stock availability, and inventory weight.

📂 Dataset Description

Source: Kaggle (Zepto Analysis Dataset)

Data Type: Structured CSV
Dataset Platform: Kaggle

🗄️ Database Creation & Data Import

Created a new database in Microsoft SSMS.

Imported the Zepto dataset into a SQL table.

Verified successful import by:

Checking total row count

Reviewing column names and data types

🔍 Initial Data Exploration

Inspected dataset structure and column count.

Identified:

NULL values

Zero-priced products

Analyzed:

In-stock vs Out-of-stock product count

🧹 Data Cleaning & Preprocessing

Removed or handled NULL values appropriately.

Converted price from paise to rupees for accurate financial analysis.

Ensured numeric columns (MRP, discount, weight) were properly formatted.

Validated stock status values.

📊 SQL Analysis & Queries Performed
1️⃣ Products with High MRP but Out of Stock

Identified premium-priced products that are currently unavailable.

Helps understand potential revenue loss.

2️⃣ Estimated Revenue for Each Category

Calculated estimated revenue using:

Selling price × available stock

Grouped results by product category.

3️⃣ Products with MRP > ₹500 and Discount < 10%

Filtered high-value products offering minimal discounts.

Useful for pricing and promotion strategy analysis.

4️⃣ Top 5 Categories with Highest Average Discount

Calculated average discount percentage per category.

Identified the top 5 categories offering maximum customer benefits.

5️⃣ Price per Gram Analysis (Products Above 100g)

Computed price per gram for products weighing more than 100g.

Sorted products to identify best value-for-money options.

6️⃣ Product Price Classification

Grouped products into:

Low

Medium

High

Based on predefined price ranges.

Useful for customer segmentation and pricing strategies.

7️⃣ Total Inventory Weight per Category

Calculated total product weight available in each category.

Helps in logistics and warehouse planning.

📈 Key Insights

Several high-MRP products were found to be out of stock.

Certain categories consistently offer higher discounts.

Price-per-gram analysis revealed significant value differences across brands.

Inventory weight distribution varied widely between categories.

✅ Conclusion

This project demonstrates effective use of SQL for real-world retail data analysis.
By cleaning data and writing optimized queries, meaningful insights were derived that can help businesses improve pricing strategies, inventory planning, and revenue estimation.
