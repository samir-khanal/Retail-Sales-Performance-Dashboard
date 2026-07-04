-- Top 5 Highest Spending Customers

SELECT
    Customer_ID,
    SUM(Total_Amount) AS Total_Spent
FROM Retail_Sales_Data
GROUP BY Customer_ID
ORDER BY Total_Spent DESC
LIMIT 5;

-- Revenue by Age Group

SELECT
CASE
    WHEN Age < 20 THEN 'Under 20'
    WHEN Age BETWEEN 20 AND 29 THEN '20-29'
    WHEN Age BETWEEN 30 AND 39 THEN '30-39'
    WHEN Age BETWEEN 40 AND 49 THEN '40-49'
    ELSE '50+'
END AS Age_Group,

SUM(Total_Amount) AS Revenue

FROM Retail_Sales_Data

GROUP BY Age_Group

ORDER BY Revenue DESC;


-- Average Spend by Gender

SELECT
    Gender,
    ROUND(AVG(Total_Amount),2) AS Average_Spend
FROM Retail_Sales_Data
GROUP BY Gender;

-- Average Price per Unit by Category
SELECT
    Product_Category,
    ROUND(AVG(Price_per_Unit),2) AS Avg_Price
FROM Retail_Sales_Data
GROUP BY Product_Category
ORDER BY Avg_Price DESC;


--Highest Revenue Transaction

SELECT *
FROM Retail_Sales_Data
ORDER BY Total_Amount DESC
LIMIT 1;

-- Lowest revenue Transaction
SELECT *
FROM Retail_Sales_Data
ORDER BY Total_Amount
LIMIT 1;

-- Customer Purchase Frequency
SELECT
    Customer_ID,
    COUNT(*) AS Number_of_Purchases
FROM Retail_Sales_Data
GROUP BY Customer_ID
ORDER BY Number_of_Purchases DESC;

-- Rank Categories by Revenue
SELECT
    Product_Category,
    SUM(Total_Amount) AS Revenue,
    RANK() OVER (
        ORDER BY SUM(Total_Amount) DESC
    ) AS Revenue_Rank
FROM Retail_Sales_Data
GROUP BY Product_Category;