CREATE DATABASE p1_retail_db;

USE p1_retail_db;

CREATE TABLE retail_sales(
transaction_id INT PRIMARY KEY,	
sale_date DATE,
sale_time TIME,
customer_id INT,
gender VARCHAR(10),
age INT,
category VARCHAR(35),
quantity INT, 
price_per_unit FLOAT, 
cogs FLOAT,
total_sale FLOAT 
);

INSERT INTO retail_sales VALUES
(1001, '2025-10-01', '09:15:00', 501, 'Male', 28, 'Electronics', 1, 45000.00, 35000.00, 45000.00),
(1002, '2025-10-01', '10:20:00', 502, 'Female', 35, 'Clothing', 3, 1500.00, 900.00, 4500.00),
(1003, '2025-10-01', '11:45:00', 503, 'Male', 40, 'Groceries', 10, 120.00, 80.00, 1200.00),
(1004, '2025-10-02', '14:05:00', 504, 'Female', 22, 'Beauty', 2, 750.00, 500.00, 1500.00),
(1005, '2025-10-02', '16:30:00', 505, 'Male', 30, 'Electronics', 1, 30000.00, 25000.00, 30000.00),
(1006, '2025-10-02', '17:10:00', 506, 'Female', 27, 'Home Decor', 4, 800.00, 500.00, 3200.00),
(1007, '2025-10-03', '10:00:00', 507, 'Male', 33, 'Sports', 2, 2500.00, 1500.00, 5000.00),
(1008, '2025-10-03', '11:30:00', 508, 'Female', 29, 'Clothing', 1, 1800.00, 1000.00, 1800.00),
(1009, '2025-10-03', '15:20:00', 509, 'Male', 38, 'Electronics', 2, 12000.00, 8000.00, 24000.00),
(1010, '2025-10-03', '18:00:00', 510, 'Female', 24, 'Groceries', 5, 200.00, 120.00, 1000.00),
(1011, '2025-10-04', '09:45:00', 511, 'Male', 31, 'Furniture', 1, 15000.00, 12000.00, 15000.00),
(1012, '2025-10-04', '12:10:00', 512, 'Female', 26, 'Beauty', 3, 650.00, 400.00, 1950.00),
(1013, '2025-10-04', '13:30:00', 513, 'Male', 41, 'Groceries', 8, 180.00, 120.00, 1440.00),
(1014, '2025-10-05', '10:40:00', 514, 'Female', 37, 'Home Decor', 2, 1100.00, 800.00, 2200.00),
(1015, '2025-10-05', '12:30:00', 515, 'Male', 23, 'Clothing', 4, 1000.00, 700.00, 4000.00),
(1016, '2025-10-05', '14:15:00', 516, 'Female', 28, 'Sports', 1, 4000.00, 2500.00, 4000.00),
(1017, '2025-10-06', '11:00:00', 517, 'Male', 45, 'Electronics', 1, 60000.00, 48000.00, 60000.00),
(1018, '2025-10-06', '13:45:00', 518, 'Female', 32, 'Furniture', 1, 18000.00, 14000.00, 18000.00),
(1019, '2025-10-06', '15:50:00', 519, 'Male', 27, 'Beauty', 2, 900.00, 500.00, 1800.00),
(1020, '2025-10-06', '17:10:00', 520, 'Female', 25, 'Groceries', 6, 150.00, 100.00, 900.00);

SELECT * FROM retail_sales LIMIT 10;

#Total number of record count
SELECT COUNT(*) FROM retail_sales;

#total no. of unique customers
SELECT COUNT(DISTINCT customer_id) FROM retail_sales;

#total no. of unique products
SELECT DISTINCT category FROM retail_sales;

# check for the null values in database
SELECT * FROM retail_sales
WHERE
	sale_date IS NULL OR sale_time IS NULL OR customer_id IS NULL OR 
    gender IS NULL OR age IS NULL OR category IS NULL OR quantity IS NULL OR price_per_unit IS NULL
    OR cogs IS NULL;

SET SQL_SAFE_UPDATES = 0;

DELETE FROM retail_sales
WHERE
    sale_date IS NULL 
    OR sale_time IS NULL 
    OR customer_id IS NULL 
    OR gender IS NULL 
    OR age IS NULL 
    OR category IS NULL 
    OR quantity IS NULL 
    OR price_per_unit IS NULL
    OR cogs IS NULL;

SET SQL_SAFE_UPDATES = 1;

#SQL query to retiece all columns for sales made on '2025-10-01'
SELECT * FROM retail_sales WHERE sale_date = '2025-10-01';

#SQL query to retrieve all the trasaction where category is clothing :
SELECT * FROM retail_sales WHERE category = 'Clothing' AND DATE_FORMAT(sale_date, '%Y-%m') = '2025-10'
AND quantity >= 4
LIMIT 1000;

#SQL query to calculate the total sales for each category
SELECT 
	category, 
    SUM(total_sale) as net_sale,
	COUNT(*) as total_orders
FROM retail_sales
GROUP BY 1;

#SQL query to find the average age of customers who purchased items from the 'beauty' category
SELECT ROUND( AVG(age), 2) as avg_age
FROM retail_sales
WHERE category = 'Beauty';

#sql query to find all the trasactions where the total_sale is greater than 1000
SELECT * FROM retail_sales
WHERE total_sale > 1000;

#sql query to find total number of trasactions made by each gender
SELECT
	category,
    gender,
    COUNT(*) as total_trans
FROM retail_sales
GROUP BY category, gender
ORDER BY 1;

#avg sale for each month find out best selling month in each year
SELECT 
       year,
       month,
       avg_sale
FROM 
(    
SELECT 
    EXTRACT(YEAR FROM sale_date) as year,
    EXTRACT(MONTH FROM sale_date) as month,
    AVG(total_sale) as avg_sale,
    RANK() OVER(PARTITION BY EXTRACT(YEAR FROM sale_date) ORDER BY AVG(total_sale) DESC) as `RANK`
FROM retail_sales
GROUP BY 1, 2
) as t1
WHERE `RANK` = 1;

#sql queries to find top 5 customers based on the highest total sales
SELECT 
	 customer_id,
     SUM(total_sale) as total_sales
FROM retail_sales
GROUP BY 1
ORDER BY 2 DESC
LIMIT 5;

# sql query to find the number of unique customers who purshcased items from each category
SELECT 
		category,
        COUNT(DISTINCT customer_id) as cnt_unique_cs
FROM retail_sales
GROUP BY category;

/*
KEY findings :
1. customers are from various age groups, across different category such as clogthing and beauty. 
2.High Value Trasactions(tracsactions greater then 1000). 
3. Customer insights 
*/











