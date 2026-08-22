-- Olist Task 1 - Verification queries

-- 1. List all tables
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;

-- 2. Check row counts
SELECT 'customers' AS table_name, COUNT(*) AS rows FROM olist_customers
UNION ALL SELECT 'geolocation', COUNT(*) FROM olist_geolocation
UNION ALL SELECT 'orders', COUNT(*) FROM olist_orders
UNION ALL SELECT 'order_items', COUNT(*) FROM olist_order_items
UNION ALL SELECT 'payments', COUNT(*) FROM olist_order_payments
UNION ALL SELECT 'reviews', COUNT(*) FROM olist_order_reviews
UNION ALL SELECT 'products', COUNT(*) FROM olist_products
UNION ALL SELECT 'sellers', COUNT(*) FROM olist_sellers
UNION ALL SELECT 'category_translation', COUNT(*) FROM product_category_translation;

-- 3. Check order statuses
SELECT order_status, COUNT(*)
FROM olist_orders
GROUP BY order_status
ORDER BY COUNT(*) DESC;

-- 4. JOIN orders with customers
SELECT
    o.order_id,
    o.customer_id,
    o.order_status,
    c.customer_city,
    c.customer_state
FROM olist_orders o
JOIN olist_customers c
    ON o.customer_id = c.customer_id
LIMIT 10;

-- 5. Example: JOIN order items with products
SELECT
    oi.order_id,
    oi.product_id,
    p.product_category_name,
    oi.price,
    oi.freight_value
FROM olist_order_items oi
JOIN olist_products p
    ON oi.product_id = p.product_id
LIMIT 10;
