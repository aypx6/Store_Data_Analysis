-- Production Environment Data Cleaning & Inventory Join
-- Assumes CSVs imported from Datasource/ (products.csv, prod_env_inventory_dataset.csv)

CREATE DATABASE PROD;
GO

USE PROD;
GO

SELECT * FROM [dbo].[prod_env_inventory_dataset];

SELECT DISTINCT Order_Date_DD_MM_YYYY
FROM [dbo].[prod_env_inventory_dataset]
WHERE Order_Date_DD_MM_YYYY IS NULL OR Order_Date_DD_MM_YYYY = '';

--------------------------------------------------------------------------------
-- Remap invalid product IDs found in production dataset:
--   21 -> 7  (Phone Case)
--   22 -> 11 (Noise-Canceling Headphones)

SELECT DISTINCT Product_ID
FROM [dbo].[prod_env_inventory_dataset]
ORDER BY Product_ID;

UPDATE [dbo].[prod_env_inventory_dataset]
SET Product_ID = 7
WHERE Product_ID = 21;

UPDATE [dbo].[prod_env_inventory_dataset]
SET Product_ID = 11
WHERE Product_ID = 22;

SELECT DISTINCT Demand
FROM [dbo].[prod_env_inventory_dataset];

--------------------------------------------------------------------------------

SELECT *
INTO new_table
FROM (
    SELECT
        a.[Order_Date_DD_MM_YYYY],
        a.product_id,
        a.availability,
        a.demand,
        b.product_name,
        b.unit_price
    FROM [dbo].[prod_env_inventory_dataset] AS a
    LEFT JOIN [dbo].[products] AS b
        ON a.product_id = b.product_id
) x;
