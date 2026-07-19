-- Supply Chain Inventory Analytics
-- File: 01_Create_Database.sql
-- Description: Create Database and Inventory Table

CREATE DATABASE SupplyChainDB;

USE SupplyChainDB;

CREATE TABLE inventory (
    Date DATE,
    SKU_ID VARCHAR(20),
    Warehouse_ID VARCHAR(20),
    Supplier_ID VARCHAR(20),
    Region VARCHAR(30),
    Units_Sold INT,
    Inventory_Level INT,
    Supplier_Lead_Time_Days INT,
    Reorder_Point INT,
    Order_Quantity INT,
    Unit_Cost DECIMAL(10,2),
    Unit_Price DECIMAL(10,2),
    Promotion_Flag TINYINT,
    Stockout_Flag TINYINT,
    Demand_Forecast INT,
    Revenue DECIMAL(12,2),
    Cost DECIMAL(12,2),
    Profit DECIMAL(12,2),
    Profit_Margin DECIMAL(8,2),
    Inventory_Gap INT,
    Revenue_Per_Unit DECIMAL(10,2),
    Cost_Per_Unit DECIMAL(10,2),
    Month VARCHAR(20),
    Quarter INT,
    Year INT,
    Weekday VARCHAR(20),
    Reorder_Needed VARCHAR(20),
    Inventory_Status VARCHAR(30),
    Lead_Time_Category VARCHAR(20)
);