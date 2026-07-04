/*
===========================================
Retail Sales Performance Analytics Project
Author: Your Name
Database: PostgreSQL
===========================================
Business Questions Answered

1. Total Revenue
2. Total Transactions
3. Revenue by Category
4. Revenue by Gender
5. Average Order Value
6. Monthly Revenue
7. Top Customers
8. Highest Value Transaction
9. Quantity Sold by Category
10. Revenue by Age
===========================================
*/

-- 1. Total Revenue

SELECT
SUM(Total_Amount) AS Total_Revenue
FROM Retail_Sales_Data;

-- 2. Total Transactions

SELECT
COUNT(*) AS Total_Transactions
FROM Retail_Sales_Data;

-- 3. Revenue by Product Category
SELECT
Product_Category,
SUM(Total_Amount) AS Revenue
FROM Retail_Sales_Data
GROUP BY Product_Category
ORDER BY Revenue DESC;

-- 4. Revenue by Gender
SELECT
Gender,
SUM(Total_Amount) AS Revenue
FROM Retail_Sales_Data
GROUP BY Gender;

-- 5. Average Customer Age
SELECT
AVG(Age) AS Average_Age
FROM Retail_Sales_Data;

-- 6. Average Order Value
SELECT
AVG(Total_Amount) AS Average_Order_Value
FROM Retail_Sales_Data;

-- 7. Top 10 Customers

SELECT
Customer_ID,
SUM(Total_Amount) AS Total_Spent
FROM Retail_Sales_Data
GROUP BY Customer_ID
ORDER BY Total_Spent DESC 
LIMIT 10;

-- 8. Total Quantity Sold by Category
SELECT
Product_Category,
SUM(Quantity) AS Quantity_Sold
FROM Retail_Sales_Data
GROUP BY Product_Category
ORDER BY Quantity_Sold DESC;

-- 9. Highest Value Transaction
SELECT *
FROM Retail_Sales_Data
ORDER BY Total_Amount DESC
LIMIT 1;

-- 10. Monthly Revenue
-- For PostgreSQL:

SELECT
EXTRACT(MONTH FROM Date) AS Month,
SUM(Total_Amount) AS Revenue
FROM Retail_Sales_Data
GROUP BY Month
ORDER BY Month;

-- 11. Revenue by Age
SELECT
Age,
SUM(Total_Amount) AS Revenue
FROM Retail_Sales_Data
GROUP BY Age
ORDER BY Age;

-- 12. Average Price Per Unit
SELECT
AVG(Price_per_Unit)
FROM Retail_Sales_Data;