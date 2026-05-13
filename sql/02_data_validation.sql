-- Count
SELECT COUNT(*) FROM olist_orders_dataset;
SELECT COUNT(*) FROM olist_customers_dataset;
SELECT COUNT(*) FROM olist_products_dataset;

-- Null Check
SELECT *
FROM olist_orders_dataset
WHERE order_id IS NULL;

--Duplicate keys
SELECT order_id, COUNT(*)
FROM olist_orders_dataset
GROUP BY order_id
HAVING COUNT(*) > 1;

-- Distinct status check
SELECT DISTINCT order_status
FROM olist_orders_dataset;

-- Referential integrity validation
SELECT oi.order_id
FROM olist_order_items_dataset oi
LEFT JOIN olist_orders_dataset o
ON oi.order_id = o.order_id
WHERE o.order_id IS NULL;
