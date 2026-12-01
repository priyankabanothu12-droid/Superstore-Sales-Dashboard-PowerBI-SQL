-- Project 2: Superstore Sales Analysis (SQL + Power BI)
-- Total Sales: 2.33M | Profit: 292K | Orders: 10K

-- 1. Total Sales, Profit and Orders by Year
SELECT YEAR(Order_Date) AS Year,
COUNT(*) AS Total_Orders,
SUM(Sales) AS Total_Sales,
SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY YEAR(Order_Date)
ORDER BY Year;

-- 2. Top 5 Sub-Categories by Sales
SELECT Sub_Category,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Sub_Category
ORDER BY Total_Sales DESC
LIMIT 5;

-- 3. Sales and Profit by Region
SELECT Region,
SUM(Sales) AS Total_Sales,
SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Region
ORDER BY Total_Sales DESC;

-- 4. Sales and Profit by Category
SELECT Category,
SUM(Sales) AS Total_Sales,
SUM(Profit) AS Total_Profit,
ROUND(SUM(Profit)/SUM(Sales)*100, 2) AS Profit_Margin_Percent
FROM superstore
GROUP BY Category;

-- 5. Top 10 Customers by Sales
SELECT Customer_Name,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Customer_Name
ORDER BY Total_Sales DESC
LIMIT 10;

-- 6. Monthly Sales Trend
SELECT YEAR(Order_Date) AS Year,
MONTH(Order_Date) AS Month,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY YEAR(Order_Date), MONTH(Order_Date)
ORDER BY Year, Month;
