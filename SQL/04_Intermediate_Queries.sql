-- Supply Chain Inventory Analytics
-- File: 04_Intermediate_Queries.sql
-- Description: Intermediate Business Analysis Queries

USE SupplyChainDB;

-- Revenue by Region
SELECT Region,SUM(Revenue) AS Total_Revenue
FROM inventory
GROUP BY Region
ORDER BY Total_Revenue DESC;

-- Revenue by Warehouse
SELECT Warehouse_ID,SUM(Revenue) AS Total_Revenue
FROM inventory
GROUP BY Warehouse_ID
ORDER BY Total_Revenue DESC;

-- Revenue by Supplier
SELECT Supplier_ID,SUM(Revenue) AS Total_Revenue
FROM inventory
GROUP BY Supplier_ID
ORDER BY Total_Revenue DESC;

-- Average Units Sold During Promotions
SELECT Promotion_Flag,AVG(Units_Sold) AS Average_Units_Sold
FROM inventory
GROUP BY Promotion_Flag;

-- Stockout Analysis
SELECT Stockout_Flag,COUNT(*) AS Total_Stockouts
FROM inventory
GROUP BY Stockout_Flag;

-- Monthly Revenue
SELECT Month,SUM(Revenue) AS Total_Revenue
FROM inventory
GROUP BY Month;

-- Top 10 Products by Revenue
SELECT SKU_ID,SUM(Revenue) AS Total_Revenue
FROM inventory
GROUP BY SKU_ID
ORDER BY Total_Revenue DESC
LIMIT 10;

-- Average Inventory by Region
SELECT Region,AVG(Inventory_Level) AS Average_Inventory
FROM inventory
GROUP BY Region;

-- Average Inventory by Warehouse
SELECT Warehouse_ID,AVG(Inventory_Level) AS Average_Inventory
FROM inventory
GROUP BY Warehouse_ID;

-- Inventory Status Distribution
SELECT Inventory_Status,COUNT(*) AS Total_Products
FROM inventory
GROUP BY Inventory_Status;