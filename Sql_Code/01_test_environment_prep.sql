-- Test Environment Setup & Inventory Join
-- Assumes CSVs imported from Datasource/ (products.csv, test_env_inventory_dataset.csv)

CREATE DATABASE test_env;
GO

USE test_env;
GO

SELECT * FROM [dbo].[products];
SELECT * FROM [dbo].[test_env_inventory_dataset];

SELECT DISTINCT product_id
FROM [dbo].[test_env_inventory_dataset];

--------------------------------------------------------------------------------

SELECT
    a.[Order_Date_DD_MM_YYYY],
    a.product_id,
    a.availability,
    a.demand,
    b.product_name,
    b.unit_price
FROM [dbo].[test_env_inventory_dataset] AS a
LEFT JOIN [dbo].[products] AS b
    ON a.product_id = b.product_id;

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
    FROM [dbo].[test_env_inventory_dataset] AS a
    LEFT JOIN [dbo].[products] AS b
        ON a.product_id = b.product_id
) x;

--------------------------------------------------------------------------------

SELECT * FROM new_table;
