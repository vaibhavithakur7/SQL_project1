-- MySQL 8 setup: run this first, then analysis.sql
CREATE DATABASE IF NOT EXISTS olist;
USE olist;
SET GLOBAL local_infile = 1;

DROP TABLE IF EXISTS orders;
CREATE TABLE orders (
  order_id VARCHAR(40),
  customer_id VARCHAR(40),
  order_status VARCHAR(100),
  order_purchase_timestamp DATETIME,
  order_approved_at DATETIME,
  order_delivered_carrier_date DATETIME,
  order_delivered_customer_date DATETIME,
  order_estimated_delivery_date DATETIME,
  INDEX (order_id)
);
LOAD DATA LOCAL INFILE 'C:/olist/olist_orders_dataset.csv' INTO TABLE orders
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"'
LINES TERMINATED BY '\n' IGNORE 1 LINES
(@order_id, @customer_id, @order_status, @order_purchase_timestamp, @order_approved_at, @order_delivered_carrier_date, @order_delivered_customer_date, @order_estimated_delivery_date)
SET order_id = NULLIF(@order_id, ''),
    customer_id = NULLIF(@customer_id, ''),
    order_status = NULLIF(@order_status, ''),
    order_purchase_timestamp = NULLIF(@order_purchase_timestamp, ''),
    order_approved_at = NULLIF(@order_approved_at, ''),
    order_delivered_carrier_date = NULLIF(@order_delivered_carrier_date, ''),
    order_delivered_customer_date = NULLIF(@order_delivered_customer_date, ''),
    order_estimated_delivery_date = NULLIF(@order_estimated_delivery_date, '');

DROP TABLE IF EXISTS order_items;
CREATE TABLE order_items (
  order_id VARCHAR(40),
  order_item_id VARCHAR(40),
  product_id VARCHAR(40),
  seller_id VARCHAR(40),
  shipping_limit_date DATETIME,
  price DECIMAL(12,2),
  freight_value DECIMAL(12,2),
  INDEX (order_id)
);
LOAD DATA LOCAL INFILE 'C:/olist/olist_order_items_dataset.csv' INTO TABLE order_items
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"'
LINES TERMINATED BY '\n' IGNORE 1 LINES
(@order_id, @order_item_id, @product_id, @seller_id, @shipping_limit_date, @price, @freight_value)
SET order_id = NULLIF(@order_id, ''),
    order_item_id = NULLIF(@order_item_id, ''),
    product_id = NULLIF(@product_id, ''),
    seller_id = NULLIF(@seller_id, ''),
    shipping_limit_date = NULLIF(@shipping_limit_date, ''),
    price = NULLIF(@price, ''),
    freight_value = NULLIF(@freight_value, '');

DROP TABLE IF EXISTS products;
CREATE TABLE products (
  product_id VARCHAR(40),
  product_category_name VARCHAR(100),
  product_name_lenght DECIMAL(12,2),
  product_description_lenght DECIMAL(12,2),
  product_photos_qty DECIMAL(12,2),
  product_weight_g DECIMAL(12,2),
  product_length_cm DECIMAL(12,2),
  product_height_cm DECIMAL(12,2),
  product_width_cm DECIMAL(12,2),
  INDEX (product_id)
);
LOAD DATA LOCAL INFILE 'C:/olist/olist_products_dataset.csv' INTO TABLE products
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"'
LINES TERMINATED BY '\n' IGNORE 1 LINES
(@product_id, @product_category_name, @product_name_lenght, @product_description_lenght, @product_photos_qty, @product_weight_g, @product_length_cm, @product_height_cm, @product_width_cm)
SET product_id = NULLIF(@product_id, ''),
    product_category_name = NULLIF(@product_category_name, ''),
    product_name_lenght = NULLIF(@product_name_lenght, ''),
    product_description_lenght = NULLIF(@product_description_lenght, ''),
    product_photos_qty = NULLIF(@product_photos_qty, ''),
    product_weight_g = NULLIF(@product_weight_g, ''),
    product_length_cm = NULLIF(@product_length_cm, ''),
    product_height_cm = NULLIF(@product_height_cm, ''),
    product_width_cm = NULLIF(@product_width_cm, '');

DROP TABLE IF EXISTS customers;
CREATE TABLE customers (
  customer_id VARCHAR(40),
  customer_unique_id VARCHAR(40),
  customer_zip_code_prefix VARCHAR(100),
  customer_city VARCHAR(100),
  customer_state VARCHAR(100),
  INDEX (customer_id)
);
LOAD DATA LOCAL INFILE 'C:/olist/olist_customers_dataset.csv' INTO TABLE customers
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"'
LINES TERMINATED BY '\n' IGNORE 1 LINES
(@customer_id, @customer_unique_id, @customer_zip_code_prefix, @customer_city, @customer_state)
SET customer_id = NULLIF(@customer_id, ''),
    customer_unique_id = NULLIF(@customer_unique_id, ''),
    customer_zip_code_prefix = NULLIF(@customer_zip_code_prefix, ''),
    customer_city = NULLIF(@customer_city, ''),
    customer_state = NULLIF(@customer_state, '');

DROP TABLE IF EXISTS order_reviews;
CREATE TABLE order_reviews (
  review_id VARCHAR(40),
  order_id VARCHAR(40),
  review_score INT,
  review_comment_title TEXT,
  review_comment_message TEXT,
  review_creation_date DATETIME,
  review_answer_timestamp DATETIME,
  INDEX (order_id)
);
LOAD DATA LOCAL INFILE 'C:/olist/olist_order_reviews_dataset.csv' INTO TABLE order_reviews
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"'
LINES TERMINATED BY '\r\n' IGNORE 1 LINES
(@review_id, @order_id, @review_score, @review_comment_title, @review_comment_message, @review_creation_date, @review_answer_timestamp)
SET review_id = NULLIF(@review_id, ''),
    order_id = NULLIF(@order_id, ''),
    review_score = NULLIF(@review_score, ''),
    review_comment_title = NULLIF(@review_comment_title, ''),
    review_comment_message = NULLIF(@review_comment_message, ''),
    review_creation_date = NULLIF(@review_creation_date, ''),
    review_answer_timestamp = NULLIF(@review_answer_timestamp, '');

DROP TABLE IF EXISTS category_translation;
CREATE TABLE category_translation (
  product_category_name VARCHAR(100),
  product_category_name_english VARCHAR(100),
  INDEX (product_category_name)
);
LOAD DATA LOCAL INFILE 'C:/olist/product_category_name_translation.csv' INTO TABLE category_translation
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"'
LINES TERMINATED BY '\r\n' IGNORE 1 LINES
(@product_category_name, @product_category_name_english)
SET product_category_name = NULLIF(@product_category_name, ''),
    product_category_name_english = NULLIF(@product_category_name_english, '');
