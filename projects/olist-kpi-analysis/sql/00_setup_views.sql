-- Load the raw Olist CSVs (gzipped) as DuckDB views.
-- Run from the project root after `python data/get_data.py`.
CREATE OR REPLACE VIEW orders    AS SELECT * FROM read_csv_auto('data/raw/olist_orders_dataset.csv.gz');
CREATE OR REPLACE VIEW items     AS SELECT * FROM read_csv_auto('data/raw/olist_order_items_dataset.csv.gz');
CREATE OR REPLACE VIEW payments  AS SELECT * FROM read_csv_auto('data/raw/olist_order_payments_dataset.csv.gz');
CREATE OR REPLACE VIEW reviews   AS SELECT * FROM read_csv_auto('data/raw/olist_order_reviews_dataset.csv.gz');
CREATE OR REPLACE VIEW customers AS SELECT * FROM read_csv_auto('data/raw/olist_customers_dataset.csv.gz');
CREATE OR REPLACE VIEW products  AS SELECT * FROM read_csv_auto('data/raw/olist_products_dataset.csv.gz');
CREATE OR REPLACE VIEW category_en AS SELECT * FROM read_csv_auto('data/raw/product_category_name_translation.csv.gz');

-- One row per delivered order with the delivery timings we need.
CREATE OR REPLACE VIEW delivered AS
SELECT
    o.order_id,
    c.customer_state                                                   AS state,
    strftime(o.order_purchase_timestamp, '%Y-%m')                      AS month,
    o.order_purchase_timestamp,
    o.order_estimated_delivery_date,
    o.order_delivered_customer_date,
    (o.order_delivered_customer_date > o.order_estimated_delivery_date)::INT AS is_late,
    date_diff('hour', o.order_approved_at, o.order_delivered_carrier_date) / 24.0           AS seller_days,
    date_diff('hour', o.order_delivered_carrier_date, o.order_delivered_customer_date) / 24.0 AS carrier_days,
    date_diff('hour', o.order_purchase_timestamp, o.order_delivered_customer_date) / 24.0     AS total_days,
    date_diff('day',  o.order_purchase_timestamp, o.order_estimated_delivery_date)            AS promised_days
FROM orders o
JOIN customers c USING (customer_id)
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL;

-- Average review score per order (a few orders have more than one review).
CREATE OR REPLACE VIEW order_review AS
SELECT order_id, AVG(review_score) AS review_score
FROM reviews
GROUP BY order_id;

-- Order value = item price + freight.
CREATE OR REPLACE VIEW order_value AS
SELECT order_id, SUM(price + freight_value) AS order_value
FROM items
GROUP BY order_id;
