--Checking data types
SELECT table_name, column_name, data_type
FROM information_schema.columns
WHERE table_schema='public';

--Checking number of records in each table
SELECT 'orders' AS table_name, COUNT(*) AS total_rows FROM olist_orders_dataset
UNION ALL
SELECT 'customers', COUNT(*) FROM olist_customers_dataset
UNION ALL
SELECT 'order_items', COUNT(*) FROM olist_order_items_dataset
UNION ALL
SELECT 'payments', COUNT(*) FROM olist_order_payments_dataset
UNION ALL
SELECT 'reviews', COUNT(*) FROM olist_order_reviews_dataset
UNION ALL
SELECT 'products', COUNT(*) FROM olist_products_dataset
UNION ALL
SELECT 'sellers', COUNT(*) FROM olist_sellers_dataset
UNION ALL
SELECT 'geolocation', COUNT(*) FROM olist_geolocation_dataset
UNION ALL
SELECT 'category_translation', COUNT(*) FROM product_category_name_translation;

SELECT COUNT(DISTINCT(customer_unique_id)) FROM olist_customers_dataset;

--Check missing values
SELECT * FROM olist_orders_dataset LIMIT 2;
SELECT COUNT(*) AS total_rows, 
COUNT(*) FILTER(WHERE order_id is NULL) AS missing_order_id,
COUNT(*) FILTER(WHERE customer_id is NULL) AS missing_customer_id,
COUNT(*) FILTER(WHERE order_status is NULL) AS missing_order_status,
COUNT(*) FILTER(WHERE order_purchase_timestamp is NULL) AS missing_order_purchase_timestamp,
COUNT(*) FILTER(WHERE order_approved_at is NULL) AS missing_order_approved_at,
COUNT(*) FILTER(WHERE order_delivered_carrier_date is NULL) AS missing_order_delivered_carrier_date,
COUNT(*) FILTER(WHERE order_delivered_customer_date is NULL) AS missing_order_delivered_customer_date,
COUNT(*) FILTER(WHERE order_estimated_delivery_date is NULL) AS missing_order_estimated_delivery_date
FROM olist_orders_dataset;

SELECT * FROM olist_order_items_dataset LIMIT 2;
SELECT COUNT(*) AS total_rows,
COUNT(*) FILTER(WHERE order_id is NULL) AS missing_order_id,
COUNT(*) FILTER(WHERE order_item_id is NULL) AS missing_order_item_id,
COUNT(*) FILTER(WHERE product_id is NULL) AS missing_product_id,
COUNT(*) FILTER(WHERE seller_id is NULL) AS missing_seller_id,
COUNT(*) FILTER(WHERE shipping_limit_date is NULL) AS missing_shipping_limit_date,
COUNT(*) FILTER(WHERE price is NULL) AS missing_price,
COUNT(*) FILTER(WHERE freight_value is NULL) AS missing_freight_value
FROM olist_order_items_dataset;

--Check order status distribution
SELECT order_status, COUNT(*)
FROM olist_orders_dataset
GROUP BY order_status;

--Validate delivery timestamps

SELECT COUNT(*) AS invalid_delivery_records
FROM olist_orders_dataset
WHERE order_delivered_customer_date < order_delivered_carrier_date
OR order_delivered_carrier_date < order_purchase_timestamp;

--Check duplicate records
SELECT order_id, COUNT(*) AS record_count
FROM olist_orders_dataset
GROUP BY order_id
HAVING COUNT(*) > 1;

SELECT customer_id, COUNT(*) AS record_count 
FROM olist_customers_dataset
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT seller_id, COUNT(*) AS record_count  
FROM olist_sellers_dataset
GROUP BY seller_id
HAVING COUNT(*) > 1;

--Order Summary View

CREATE OR REPLACE VIEW vw_order_summary AS

WITH item_summary AS(

	--Aggregate order items at order level
)