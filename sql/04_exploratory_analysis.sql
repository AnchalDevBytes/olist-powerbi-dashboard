-- Revenue Trend
SELECT
    DATE_TRUNC('month', purchase_date) AS month,
    SUM(payment_value) AS revenue
FROM bi_fact_sales
GROUP BY 1
ORDER BY 1;

-- Top Categories
SELECT
    category,
    SUM(price) AS revenue
FROM bi_fact_sales
GROUP BY 1
ORDER BY revenue DESC
LIMIT 10;

-- Top State
SELECT
    customer_state,
    SUM(payment_value) AS revenue
FROM bi_fact_sales
GROUP BY 1
ORDER BY revenue DESC;

-- Delivery Performace
SELECT
    is_late,
    COUNT(*) AS orders
FROM bi_fact_order
GROUP BY 1;

-- Review Distribution
SELECT
    review_score,
    COUNT(*)
FROM bi_fact_review_latest
GROUP BY 1
ORDER BY 1;
