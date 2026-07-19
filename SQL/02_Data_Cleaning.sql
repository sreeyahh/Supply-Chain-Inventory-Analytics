-- Supply Chain Inventory Analytics
-- File: 02_Data_Cleaning.sql
-- Description: Data Validation and Cleaning Queries

USE SupplyChainDB;

-- Total Number of Records
SELECT COUNT(*) AS Total_Records FROM inventory;

-- Check for Missing Values
SELECT * FROM inventory
WHERE Date IS NULL
   OR SKU_ID IS NULL
   OR Warehouse_ID IS NULL
   OR Supplier_ID IS NULL
   OR Region IS NULL;

-- Check for Duplicate Records
SELECT Date,SKU_ID,COUNT(*) AS Duplicate_Count
FROM inventory
GROUP BY Date, SKU_ID
HAVING COUNT(*) > 1;

-- Check for Negative Inventory
SELECT * FROM inventory
WHERE Inventory_Level < 0;

-- Check for Negative Unit Cost
SELECT * FROM inventory
WHERE Unit_Cost < 0;

-- Check for Negative Unit Price
SELECT * FROM inventory
WHERE Unit_Price < 0;

-- Check for Negative Units Sold
SELECT * FROM inventory
WHERE Units_Sold < 0;

-- View Distinct Regions
SELECT DISTINCT Region FROM inventory;
