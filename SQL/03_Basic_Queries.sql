-- Supply Chain Inventory Analytics
-- File: 03_Basic_Queries.sql
-- Description: Basic Business Analysis Queries

USE SupplyChainDB;

-- Total Revenue
SELECT SUM(Revenue) AS Total_Revenue
FROM inventory;

-- Total Profit
SELECT SUM(Profit) AS Total_Profit
FROM inventory;

-- Average Revenue
SELECT AVG(Revenue) AS Average_Revenue
FROM inventory;

-- Average Profit
SELECT AVG(Profit) AS Average_Profit
FROM inventory;

-- Highest Revenue
SELECT MAX(Revenue) AS Highest_Revenue
FROM inventory;

-- Lowest Revenue
SELECT MIN(Revenue) AS Lowest_Revenue
FROM inventory;

-- Average Inventory Level
SELECT AVG(Inventory_Level) AS Average_Inventory
FROM inventory;

-- Average Supplier Lead Time
SELECT AVG(Supplier_Lead_Time_Days) AS Average_Lead_Time
FROM inventory;

-- Total Number of Products
SELECT COUNT(DISTINCT SKU_ID) AS Total_SKUs
FROM inventory;

-- Total Number of Warehouses
SELECT COUNT(DISTINCT Warehouse_ID) AS Total_Warehouses
FROM inventory;