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

## Key Business Insights

Across **January 1 – March 31, 2023 (90 days)**, the cleaned dataset covers **5,343 distinct orders**, **12,097 sold items**, and **$159,217.90 in total revenue** (after removing **137 rows** with missing `item_id` values from **12,234** raw records).

- **Category Performance (Revenue vs. Volume):**
  - **Italian** leads total revenue at **$49,462.70** driven by a higher average menu price (**$16.78**).
  - **Asian** leads unit volume at **3,470 units**and ranks second in revenue at **$46,720.65** delivering the highest revenue per menu item (**$5,840.08**).
  - **Mexican** generates **$34,796.80**  and **American** generates **$28,237.75** .
  - 
- **Top & Bottom Menu Items:**
  - **Highest Revenue:** **Korean Beef Bowl** ($17.95, 588 units) leads at **$10,554.60** (**6.63%** of total revenue), followed by **Spaghetti & Meatballs** ($8,436.50), **Tofu Pad Thai** ($8,149.00), **Cheeseburger** ($8,132.85), and **Hamburger** ($8,054.90).
  - **Highest Unit Volume:** **Hamburger** (622 units) and **Edamame** ($5.00, 620 units) sell the most units.
  - **Lowest Revenue:** **Chicken Tacos** ($1,469.85; 123 units), **Potstickers** ($1,845.00; 205 units), **Chips & Guacamole** ($2,133.00), **Hot Dog** ($2,313.00), and **Cheese Quesadillas** ($2,446.50).
- **Day-of-Week & Hourly Trends:**
  - **Monday** is the strongest day (**$26,007.45** across **881 orders**), followed by **Friday** ($23,707.95) and **Tuesday** ($23,356.00). **Wednesday** is the slowest day (**$19,902.30** across **680 orders**).
  - Sales peak during **lunch (12:00 PM – 1:59 PM: $42,358.65)** and **dinner (5:00 PM – 6:59 PM: $34,731.00)**, with a mid-afternoon dip between **2:00 PM and 3:59 PM** and sharp tapering after **10:00 PM**.

## Recommended Actions

1. **Staff & Prep for Peak Windows:** Schedule peak kitchen and fulfillment staffing ahead of **12:00 PM – 1:00 PM** and **5:00 PM – 6:00 PM**, keeping high-velocity mains (**Korean Beef Bowl**, **Hamburger**, **Cheeseburger**, **Tofu Pad Thai**, **Spaghetti & Meatballs**) prepped before rushes.
2. **Increase Basket Size Above 2.26 Items:** Test add-on prompts or combo bundles pairing popular low-cost starters/sides (**Edamame**, **French Fries**) with Italian and Asian entrees to lift the **$24.90** median order value.
3. **Target Wednesday & Afternoon Lulls:** Run mid-week promotions on **Wednesdays** and afternoon combo deals from **2:00 PM – 4:00 PM** to smooth out off-peak revenue dips.
4. **Re-Merchandise or Trim Slow Movers:** Bundle or promote low-volume items like **Chicken Tacos** (123 units) and **Potstickers** (205 units), or streamline them to reduce prep waste.
5. **Fix POS `item_id` Logging:** Investigate the **137 order records** with `NULL` `item_id` values to prevent unattributed sales data in future reporting.
