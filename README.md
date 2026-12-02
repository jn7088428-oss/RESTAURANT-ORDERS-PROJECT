# RESTAURANT-ORDERS-PROJECT# Restaurant Order Analysis

An end-to-end data cleaning, SQL aggregation, and Tableau visualization project analyzing restaurant menu items, order volume, and revenue patterns across categories, menu items, days of the week, and hours of the day.

## Project Structure

- `data/menu_items.csv` — Menu catalog with item IDs, item names, categories, and unit prices.
- `data/order_details.csv` — Order line items with order IDs, dates, times, and referenced item IDs.
- `sql/restaurant_orders.sql` — MySQL script for UTF-8 BOM column cleanup, null/duplicate checks, and reusable analytical views (`JOINED_DATA`, `CATEGORY_REVENUE`, `ITEM_REVENUE`, `ORDER_REVENUE`, `DESCRIPTIVE_STATISTICS`, `REVENUE_PER_HOUR`, `REVENUE_PER_DAY`).
- `tableau/restaurant_orders.twb` — Tableau workbook connecting to the `restaurant_order_analysis_project` MySQL database with `Dashboard 1` and `Dashboard 2`.

## Workflow & Key Steps

1. **Data Cleaning in SQL (`RESTAURANT ORDERS SQL.sql`):**
   - Fixed UTF-8 BOM column names (`ï»¿order_details_id` → `order_details_id`, `ï»¿menu_item_id` → `menu_item_id`).
   - Audited nulls across key columns and removed rows where `item_id IS NULL`.
   - Checked primary key uniqueness (`order_details_id` and `menu_item_id`) for duplicates.
2. **Analytical Views:**
   - Built summary views for category performance, item-level units and revenue, order totals, descriptive order statistics, hourly sales, and day-of-week sales.
3. **Visualizations (Tableau):**
   - **Dashboard 1:** Executive overview featuring Total Orders, Total Revenue, Category Revenue & Units Sold, Top 10 Items by Revenue, Units & Revenue per Day, and Units Sold & Revenue per Hour.
   - **Dashboard 2:** Detailed drill-down pairing Order Revenue with Item Revenue & Units Sold and filter actions.

## How to Run

1. Import `menu_items.csv` and `order_details.csv` into a MySQL database named `restaurant_order_analysis_project`.
2. Execute `sql/restaurant_orders.sql` in MySQL Workbench or your SQL client to clean the data and create the views.
3. Open `tableau/restaurant_orders.twb` in Tableau Desktop and point the MySQL connection (`127.0.0.1:3306`) to your local database instance.
