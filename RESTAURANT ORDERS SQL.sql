USE `restaurant_order_analysis_project`;

SELECT*
FROM order_details;

ALTER TABLE order_details
RENAME COLUMN ï»¿order_details_id TO order_details_id;

SELECT *
FROM order_details
WHERE order_details_id IS NULL;

SELECT *
FROM order_details
WHERE order_id IS NULL;

SELECT *
FROM order_details
WHERE order_date IS NULL;

SELECT *
FROM order_details
WHERE order_time IS NULL;

SELECT *
FROM order_details
WHERE item_id IS NULL;

SELECT count(*)
FROM order_details;

WITH NULL_CTE AS(
SELECT *
FROM order_details
WHERE item_id IS NULL)
SELECT count(*)
FROM NULL_CTE;

DELETE 
FROM order_details
WHERE item_id IS NULL;

SELECT order_details_id,count(*) as duplicate_count
FROM order_details
GROUP BY order_details_id
HAVING count(*)>1;

SELECT *
FROM menu_items;

ALTER TABLE menu_items
RENAME COLUMN ï»¿menu_item_id TO menu_item_id;

SELECT menu_item_id, count(*) AS Duplicate_Count
FROM  menu_items
GROUP BY menu_item_id
HAVING count(*)>1;

CREATE VIEW JOINED_DATA AS
SELECT *
FROM menu_items
JOIN order_details
ON menu_items.menu_item_id=order_details.item_id;

CREATE VIEW CATEGORY_REVENUE AS
SELECT category,COUNT(order_details_id) as UNITS_SOLD,ROUND(sum(price),2) AS TOTAL_REVENUE
FROM order_details
JOIN menu_items
ON menu_items.menu_item_id=order_details.item_id
GROUP BY category
ORDER BY TOTAL_REVENUE DESC;

CREATE VIEW ITEM_REVENUE AS
SELECT item_name,price AS UNIT_PRICE,COUNT(order_details_id) as UNITS_SOLD,ROUND(sum(price),2) AS TOTAL_REVENUE_PER_ITEM
FROM order_details
LEFT JOIN menu_items
ON menu_items.menu_item_id=order_details.item_id
GROUP BY item_name,price
ORDER BY TOTAL_REVENUE_PER_ITEM DESC;

CREATE VIEW ORDER_REVENUE AS
SELECT order_id,ROUND(sum(price),2) AS TOTAL_REVENUE_PER_ORDER
FROM order_details
JOIN menu_items
ON menu_items.menu_item_id=order_details.item_id
GROUP BY order_id
ORDER BY TOTAL_REVENUE_PER_ORDER DESC ;

CREATE VIEW DESCRIPTIVE_STATISTICS AS
WITH ORDER_CTE AS(
SELECT order_id,ROUND(sum(price),2) AS ORDER_REVENUE
FROM order_details
JOIN menu_items
ON menu_items.menu_item_id=order_details.item_id
GROUP BY order_id)
SELECT COUNT(*) AS NO_ORDERS,ROUND(SUM(ORDER_REVENUE),2),ROUND(AVG(ORDER_REVENUE),2),MIN(ORDER_REVENUE),MAX(ORDER_REVENUE)
FROM ORDER_CTE;
       

CREATE VIEW REVENUE_PER_HOUR AS
SELECT HOUR(order_time)AS `HOUR`,COUNT(order_details_id) as UNITS_SOLD,ROUND(sum(price),2) AS TOTAL_REVENUE_PER_HOUR
FROM order_details
JOIN menu_items
ON menu_items.menu_item_id=order_details.item_id
GROUP BY HOUR(order_time);

CREATE VIEW REVENUE_PER_DAY AS
SELECT DAYNAME(order_date) AS DAY_OF_THE_WEEK, COUNT(order_details_id) as UNITS_SOLD,ROUND(sum(price),2) AS TOTAL_REVENUE_PER_DAY
FROM menu_items
JOIN order_details
ON menu_items.menu_item_id=order_details.item_id
GROUP BY DAYNAME(order_date)
ORDER BY TOTAL_REVENUE_PER_DAY DESC ;