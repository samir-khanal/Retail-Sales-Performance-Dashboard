/*
=========================================
01_Data_Validation.sql

Purpose:
Validate the retail sales dataset before
performing business analysis.
=========================================
*/

-- 1. Preview the dataset
SELECT *
FROM Retail_Sales_Data
LIMIT 10;

-- 2. Total number of records
SELECT COUNT(*) AS Total_Records
FROM Retail_Sales_Data;

-- 3. Number of unique customers
SELECT COUNT(DISTINCT Customer_ID) AS Unique_Customers
FROM Retail_Sales_Data;

-- 4. Check for NULL values
SELECT
    SUM(CASE WHEN Transaction_ID IS NULL THEN 1 ELSE 0 END) AS Null_Transaction_ID,
    SUM(CASE WHEN Date IS NULL THEN 1 ELSE 0 END) AS Null_Date,
    SUM(CASE WHEN Customer_ID IS NULL THEN 1 ELSE 0 END) AS Null_Customer_ID,
    SUM(CASE WHEN Gender IS NULL THEN 1 ELSE 0 END) AS Null_Gender,
    SUM(CASE WHEN Age IS NULL THEN 1 ELSE 0 END) AS Null_Age,
    SUM(CASE WHEN Product_Category IS NULL THEN 1 ELSE 0 END) AS Null_Category,
    SUM(CASE WHEN Quantity IS NULL THEN 1 ELSE 0 END) AS Null_Quantity,
    SUM(CASE WHEN Price_per_Unit IS NULL THEN 1 ELSE 0 END) AS Null_Price,
    SUM(CASE WHEN Total_Amount IS NULL THEN 1 ELSE 0 END) AS Null_Total
FROM Retail_Sales_Data;

-- 5. Check for duplicate Transaction IDs
SELECT
    Transaction_ID,
    COUNT(*) AS Duplicate_Count
FROM Retail_Sales_Data
GROUP BY Transaction_ID
HAVING COUNT(*) > 1;

-- 6. Date range of the dataset
SELECT
    MIN(Date) AS Start_Date,
    MAX(Date) AS End_Date
FROM Retail_Sales_Data;

-- 7. Distinct product categories
SELECT DISTINCT Product_Category
FROM Retail_Sales_Data
ORDER BY Product_Category;

-- 8. Validate Quantity values
SELECT
    MIN(Quantity) AS Min_Quantity,
    MAX(Quantity) AS Max_Quantity,
    AVG(Quantity) AS Avg_Quantity
FROM Retail_Sales_Data;

-- 9. Validate Price values
SELECT
    MIN(Price_per_Unit) AS Min_Price,
    MAX(Price_per_Unit) AS Max_Price,
    AVG(Price_per_Unit) AS Avg_Price
FROM Retail_Sales_Data;

-- 10. Validate Total Amount values
SELECT
    MIN(Total_Amount) AS Min_Total,
    MAX(Total_Amount) AS Max_Total,
    AVG(Total_Amount) AS Avg_Total
FROM Retail_Sales_Data;