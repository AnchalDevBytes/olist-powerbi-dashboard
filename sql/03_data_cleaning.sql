-- Convert timestamps to dates
SELECT
    order_purchase_timestamp::date
FROM olist_orders_dataset;

-- Handle missing product category names
SELECT
    COALESCE(product_category_name, 'unknown')
FROM olist_products_dataset;

-- Calculate product volume
SELECT
    product_length_cm *
    product_height_cm *
    product_width_cm AS volume_cm3
FROM olist_products_dataset;
