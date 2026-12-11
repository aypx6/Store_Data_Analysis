# Store Inventory & Demand Analysis

SQL Server data preparation and Power BI inventory analytics comparing **Test** and **Production** store inventory environments against a product catalog (`products.csv`).

## Repository Structure

- `Datasource/`
  - `products.csv` — Product catalog (20 products with `Product ID`, `Product Name`, `Unit Price ($)`).
  - `test_env_inventory_dataset.csv` — Test environment inventory & demand records.
  - `prod_env_inventory_dataset.csv` — Production environment inventory & demand records.
- `Sql_Code/`
  - `01_test_environment_prep.sql` — Creates `test_env` database and joins inventory with product details into `new_table`.
  - `02_prod_environment_prep.sql` — Creates `PROD` database, checks missing dates, remaps invalid product IDs (`21 -> 7`, `22 -> 11`), and creates `new_table`.
- `PowerBI Dashboard/`
  - `Dashboard.pbix` — 2-page Power BI report (`Page 1`, `Page 2`) with embedded data model and KPI cards.
- `assets/`
  - `dashboard_page_1.jpg` & `dashboard_page_2.jpg` — Rendered Power BI dashboard views.
  - `page_1_background.png` & `page_2_background.png` — Dashboard canvas background templates used in `Dashboard.pbix`.

## Dashboard View

### Page 1 — Profit & Loss Overview
![Dashboard Page 1](assets/dashboard_page_1.jpg)

### Page 2 — Demand, Availability & Supply Shortage
![Dashboard Page 2](assets/dashboard_page_2.jpg)

## Workflow

1. Import `Datasource/products.csv`, `Datasource/test_env_inventory_dataset.csv`, and `Datasource/prod_env_inventory_dataset.csv` into SQL Server (`test_env` and `PROD` databases).
2. Run `Sql_Code/01_test_environment_prep.sql` and `Sql_Code/02_prod_environment_prep.sql` to clean invalid `Product_ID` values and materialize `new_table`.
3. Open `PowerBI Dashboard/Dashboard.pbix` in Power BI Desktop to explore the report.
