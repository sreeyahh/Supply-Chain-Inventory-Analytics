-- Supply Chain Inventory Analytics
-- File: 05_Advanced_Queries.sql
-- Description: Advanced SQL Queries

USE SupplyChainDB;

-- Categorize Products Based on Revenue
SELECT SKU_ID,Revenue,
    CASE
        WHEN Revenue > 50000 THEN 'High Revenue'
        WHEN Revenue BETWEEN 20000 AND 50000 THEN 'Medium Revenue'
        ELSE 'Low Revenue'
    END AS Revenue_Category
FROM inventory;

-- Assign Row Numbers Based on Revenue
SELECT SKU_ID,Revenue,
ROW_NUMBER() OVER(ORDER BY Revenue DESC) AS Row_Number
FROM inventory;

-- Rank Products Based on Revenue
SELECT SKU_ID,Revenue,
RANK() OVER(ORDER BY Revenue DESC) AS Revenue_Rank
FROM inventory;

-- Dense Rank Products Based on Revenue
SELECT SKU_ID, Revenue,
DENSE_RANK() OVER(ORDER BY Revenue DESC) AS Dense_Rank
FROM inventory;

-- Calculate Running Total of Revenue
SELECT Date,Revenue,
SUM(Revenue) OVER(ORDER BY Date) AS Running_Total
FROM inventory;

-- Calculate 7-Day Moving Average Revenue
SELECT Date,Revenue,
AVG(Revenue) OVER(
        ORDER BY Date
        ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
    ) AS Moving_Average
FROM inventory;

-- Compare Current Revenue with Previous Revenue
SELECT Date,Revenue,
LAG(Revenue) OVER(ORDER BY Date) AS Previous_Revenue
FROM inventory;

-- Compare Current Revenue with Next Revenue
SELECT Date,Revenue,
LEAD(Revenue) OVER(ORDER BY Date) AS Next_Revenue
FROM inventory;

-- Calculate Revenue Difference from Previous Record
SELECT Date,Revenue,
Revenue - LAG(Revenue) OVER(ORDER BY Date) AS Revenue_Difference
FROM inventory;

-- Rank Warehouses by Revenue
SELECT Warehouse_ID,SUM(Revenue) AS Total_Revenue,
RANK() OVER(ORDER BY SUM(Revenue) DESC) AS Warehouse_Rank
FROM inventory
GROUP BY Warehouse_ID;

-- Rank Suppliers by Average Lead Time
SELECT Supplier_ID,AVG(Supplier_Lead_Time_Days) AS Average_Lead_Time,
DENSE_RANK() OVER(ORDER BY AVG(Supplier_Lead_Time_Days) DESC) AS Supplier_Rank
FROM inventory
GROUP BY Supplier_ID;

-- Find Top Revenue Product in Each Region
SELECT *
FROM (
    SELECT
        Region,
        SKU_ID,
        Revenue,
        ROW_NUMBER() OVER(PARTITION BY Region ORDER BY Revenue DESC) AS rn
    FROM inventory
) ranked
WHERE rn = 1;

-- Region-wise Revenue Analysis Using CTE
WITH RegionRevenue AS (
    SELECT
        Region,
        SUM(Revenue) AS Total_Revenue
    FROM inventory
    GROUP BY Region
)
SELECT *
FROM RegionRevenue
ORDER BY Total_Revenue DESC;

-- Create Region Summary View
CREATE VIEW Region_Summary AS
SELECT
    Region,
    SUM(Revenue) AS Revenue,
    SUM(Profit) AS Profit,
    AVG(Inventory_Level) AS Average_Inventory
FROM inventory
GROUP BY Region;

-- Top 5 Revenue Generating Products
SELECT SKU_ID, SUM(Revenue) AS Total_Revenue
FROM inventory
GROUP BY SKU_ID
ORDER BY Total_Revenue DESC
LIMIT 5;

-- Bottom 5 Revenue Generating Products
SELECT SKU_ID, SUM(Revenue) AS Total_Revenue
FROM inventory
GROUP BY SKU_ID
ORDER BY Total_Revenue
LIMIT 5;

-- Calculate Revenue Contribution by Region
SELECT Region,SUM(Revenue) AS Total_Revenue,
ROUND(
        SUM(Revenue) * 100 /
        (SELECT SUM(Revenue) FROM inventory),
        2
    ) AS Revenue_Percentage
FROM inventory
GROUP BY Region
ORDER BY Total_Revenue DESC;

-- Find Products Requiring Reorder
SELECT SKU_ID, Inventory_Level,Reorder_Point
FROM inventory
WHERE Inventory_Level <= Reorder_Point;

-- Find Suppliers with Above Average Lead Time
SELECT Supplier_ID,AVG(Supplier_Lead_Time_Days) AS Average_Lead_Time
FROM inventory
GROUP BY Supplier_ID
HAVING AVG(Supplier_Lead_Time_Days) >
(
    SELECT AVG(Supplier_Lead_Time_Days)
    FROM inventory
);

-- Calculate Profit Margin by Region
SELECT Region, ROUND(AVG(Profit_Margin),2) AS Average_Profit_Margin
FROM inventory
GROUP BY Region
ORDER BY Average_Profit_Margin DESC;