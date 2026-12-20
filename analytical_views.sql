-- Reconstruction from the analysis notebook's required columns.
-- Aggregate one-to-many item and review tables separately before joining.
CREATE OR REPLACE VIEW vw_order_summary AS
WITH item_summary AS (
    SELECT order_id, COUNT(*) AS total_items, SUM(price) AS item_revenue,
           SUM(freight_value) AS total_freight
    FROM olist_order_items_dataset GROUP BY order_id
),
review_summary AS (
    SELECT order_id, AVG(review_score) AS avg_review_score
    FROM olist_order_reviews_dataset GROUP BY order_id
)
SELECT o.*, c.customer_unique_id, c.customer_state, c.customer_city,
       COALESCE(i.total_items, 0) AS total_items,
       COALESCE(i.item_revenue, 0) AS item_revenue,
       COALESCE(i.total_freight, 0) AS total_freight,
       r.avg_review_score
FROM olist_orders_dataset o
LEFT JOIN olist_customers_dataset c ON c.customer_id = o.customer_id
LEFT JOIN item_summary i ON i.order_id = o.order_id
LEFT JOIN review_summary r ON r.order_id = o.order_id;

CREATE OR REPLACE VIEW vw_product_summary AS
SELECT i.*, o.order_status, p.product_category_name,
       COALESCE(t.product_category_name_english, p.product_category_name, 'unknown') AS category_name
FROM olist_order_items_dataset i
JOIN olist_orders_dataset o ON o.order_id = i.order_id
LEFT JOIN olist_products_dataset p ON p.product_id = i.product_id
LEFT JOIN product_category_name_translation t ON t.product_category_name = p.product_category_name;
