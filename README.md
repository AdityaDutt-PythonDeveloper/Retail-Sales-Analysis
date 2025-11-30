Retail Sales Analysis SQL Project

This project analyzes a retail sales dataset using SQL to uncover customer insights, sales trends, product performance, and overall business patterns. It includes data cleaning, exploration, and analytical SQL queries to generate meaningful insights.

📌 Project Overview

The project simulates a retail store’s transactional database with details such as customer demographics, product categories, quantity sold, sales amount, cost, and date-time of purchase.

The goal is to perform:

Data cleaning

Data validation

Exploratory Data Analysis (EDA)

Business insights generation

Advanced SQL analytics using window functions

📂 Database Structure
Table: retail_sales
Column Name	Description
transaction_id	Unique ID for each sale
sale_date	Date of transaction
sale_time	Time of transaction
customer_id	Unique customer identifier
gender	Male/Female
age	Customer age
category	Product category
quantity	Units sold
price_per_unit	Selling price per unit
cogs	Cost of goods sold
total_sale	Total sale amount
🛠️ SQL Tasks Performed
1. Database & Table Creation

Created p1_retail_db database

Designed retail_sales table with proper data types

Inserted 20 sample retail transactions

2. Data Quality Checks

Total record count

Unique product categories

Unique customer count

NULL value detection

Removed invalid/NULL rows

3. Exploratory SQL Queries

Retrieve all sales on a specific date

Filter records by category (e.g., Clothing)

Identify transactions with high sales (>1000)

Find unique customers per category

Gender-wise transaction count

Average customer age for Beauty category

4. Sales Analysis Queries

Total sales per category

Top 5 customers by sales

Monthly sales ranking using window functions

Best-selling month in each year

Region-wise and customer-wise insights

📊 Key Insights

Customers belong to diverse age groups and purchase across multiple categories.

Electronics and Clothing show frequent high-value transactions.

Some categories (Beauty, Home Decor) attract younger customers.

Several transactions exceed ₹1000, indicating strong product demand.

Window function analysis highlights peak-performing months.

📁 How to Run the Project

Copy the SQL script into MySQL Workbench or any SQL client.

Run the database and table creation commands.

Insert sample data.

Execute analysis queries step-by-step.

🚀 Skills Demonstrated

SQL Data Cleaning

SQL Aggregations & Grouping

Window Functions

Data Validation

Analytical Problem Solving

Business Insights Generation

📜 License

This project is for learning and demonstration purposes. You are free to use, modify, and build upon it.
