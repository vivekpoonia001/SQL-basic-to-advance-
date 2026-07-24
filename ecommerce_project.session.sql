-- CREATE TABLE customers (
--     customer_id VARCHAR(50) PRIMARY KEY,
--     customer_unique_id VARCHAR(50),
--     customer_zip_code_prefix VARCHAR(10),
--     customer_city VARCHAR(100),
--     customer_state VARCHAR(5)
-- );

-- CREATE TABLE sellers (
--     seller_id VARCHAR(50) PRIMARY KEY,
--     seller_zip_code_prefix VARCHAR(10),
--     seller_city VARCHAR(100),
--     seller_state VARCHAR(5)
-- );

-- CREATE TABLE products (
--     product_id VARCHAR(50) PRIMARY KEY,
--     product_category_name VARCHAR(100),
--     product_name_lenght INT,
--     product_description_lenght INT,
--     product_photos_qty INT,
--     product_weight_g INT,
--     product_length_cm INT,
--     product_height_cm INT,
--     product_width_cm INT
-- );

-- CREATE TABLE product_category_name_translation (
--     product_category_name VARCHAR(100) PRIMARY KEY,
--     product_category_name_english VARCHAR(100)
-- );

-- CREATE TABLE orders (
--     order_id VARCHAR(50) PRIMARY KEY,
--     customer_id VARCHAR(50) REFERENCES customers(customer_id),
--     order_status VARCHAR(20),
--     order_purchase_timestamp TIMESTAMP,
--     order_approved_at TIMESTAMP,
--     order_delivered_carrier_date TIMESTAMP,
--     order_delivered_customer_date TIMESTAMP,
--     order_estimated_delivery_date TIMESTAMP
-- );

-- CREATE TABLE order_items (
--     order_id VARCHAR(50) REFERENCES orders(order_id),
--     order_item_id INT,
--     product_id VARCHAR(50) REFERENCES products(product_id),
--     seller_id VARCHAR(50) REFERENCES sellers(seller_id),
--     shipping_limit_date TIMESTAMP,
--     price NUMERIC(10,2),
--     freight_value NUMERIC(10,2),
--     PRIMARY KEY (order_id, order_item_id)
-- );

-- CREATE TABLE order_payments (
--     order_id VARCHAR(50) REFERENCES orders(order_id),
--     payment_sequential INT,
--     payment_type VARCHAR(20),
--     payment_installments INT,
--     payment_value NUMERIC(10,2),
--     PRIMARY KEY (order_id, payment_sequential)
-- );

-- CREATE TABLE order_reviews (
--     review_id VARCHAR(50),
--     order_id VARCHAR(50) REFERENCES orders(order_id),
--     review_score INT,
--     review_comment_title VARCHAR(200),
--     review_comment_message TEXT,
--     review_creation_date TIMESTAMP,
--     review_answer_timestamp TIMESTAMP
-- );

-- CREATE TABLE geolocation (
--     geolocation_zip_code_prefix VARCHAR(10),
--     geolocation_lat NUMERIC(10,6),
--     geolocation_lng NUMERIC(10,6),
--     geolocation_city VARCHAR(100),
--     geolocation_state VARCHAR(5)
-- );
-- SELECT table_name 
-- FROM information_schema.tables 
-- WHERE table_schema = 'public';
-- Total revenue
-- SELECT SUM(payment_value) AS total_revenue
-- FROM order_payments;
--Olist processed a total of ₹16,008,872.12

-- Monthly revenue trend
-- SELECT DATE_TRUNC('month', o.order_purchase_timestamp) AS month,
--        SUM(p.payment_value) AS revenue
-- FROM orders o
-- JOIN order_payments p ON o.order_id = p.order_id
-- GROUP BY 1
-- ORDER BY 1;


-- Revenue by customer state
-- SELECT c.customer_state,
--        SUM(p.payment_value) AS revenue
-- FROM orders o
-- JOIN customers c ON o.customer_id = c.customer_id
-- JOIN order_payments p ON o.order_id = p.order_id
-- GROUP BY c.customer_state
-- ORDER BY revenue DESC;

-- top selling categories
-- SELECT pr.product_category_name,
--        COUNT(*) AS items_sold,
--        SUM(oi.price) AS revenue
-- FROM order_items oi
-- JOIN products pr ON oi.product_id = pr.product_id
-- GROUP BY pr.product_category_name
-- ORDER BY revenue DESC
-- LIMIT 10;
--Avg price per category 
-- SELECT pr.product_category_name,
--        ROUND(AVG(oi.price), 2) AS avg_price
-- FROM order_items oi
-- JOIN products pr ON oi.product_id = pr.product_id
-- GROUP BY pr.product_category_name
-- ORDER BY avg_price DESC;

-- top cities by Customer count
-- SELECT customer_city, COUNT(*) AS total_customers
-- FROM customers
-- GROUP BY customer_city
-- ORDER BY total_customers DESC
-- LIMIT 10;

-- Avg  Order Value
-- SELECT  ROUND(AVG(order_total),2) AS avg_order_value
-- FROM (
--     SELECT order_id, SUM(payment_value) AS order_total
--     FROM order_payments
--     GROUP BY order_id
-- ) sub;

--Late Vs/Timely delivery
-- SELECT 
--     CASE 
--         WHEN order_delivered_customer_date > order_estimated_delivery_date THEN 'Late'
--         ELSE 'On time'
--     END AS delivery_status,
--     COUNT(*) AS total_orders
-- FROM orders
-- WHERE order_delivered_customer_date IS NOT NULL
-- GROUP BY delivery_status;

--Payment Method type
-- SELECT payment_type, COUNT(*) AS total_used,
--        SUM(payment_value) AS total_value
-- FROM order_payments
-- GROUP BY payment_type
-- ORDER BY total_value DESC;

--Avg Review Score 
-- SELECT ROUND(AVG(review_score), 2) AS avg_review_score
-- FROM order_reviews;

-- customer pay in installment or full payment
-- SELECT payment_installments, COUNT(*) AS total_orders
-- FROM order_payments
-- GROUP BY payment_installments
-- ORDER BY payment_installments;


SELECT r.review_score,
       ROUND(AVG(EXTRACT(EPOCH FROM (o.order_delivered_customer_date - o.order_estimated_delivery_date)) / 86400), 1) AS avg_delay_days
FROM order_reviews r
JOIN orders o ON r.order_id = o.order_id
WHERE o.order_delivered_customer_date IS NOT NULL
GROUP BY r.review_score
ORDER BY r.review_score;