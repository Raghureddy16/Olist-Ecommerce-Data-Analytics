
CREATE DATABASE olist_ecommerce;
use olist_ecommerce;

# Olist_customer Dataset -- 1
create table customers (
	customer_id varchar(50),
    customer_unique_id varchar(50),
    customer_zip_code_prefix int,
    customer_city varchar(100),
    customer_state varchar(10) );
SELECT @@secure_file_priv;
SELECT @@secure_file_priv;
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_customers_dataset.csv'
INTO TABLE customers
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;
select * from customers;
select count(*) from customers;


# olist_orders_dataset dataset -- 2
CREATE TABLE orders (
    order_id VARCHAR(50),
    customer_id VARCHAR(50),
    order_status VARCHAR(30),
    order_purchase_timestamp DATETIME NULL,
    order_approved_at DATETIME NULL,
    order_delivered_carrier_date DATETIME NULL,
    order_delivered_customer_date DATETIME NULL,
    order_estimated_delivery_date DATETIME NULL
);
DESCRIBE orders;
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_orders_dataset.csv'
INTO TABLE orders
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    order_id,
    customer_id,
    order_status,
    @purchase,
    @approved,
    @carrier,
    @delivered,
    @estimated
)
SET
    order_purchase_timestamp =
        STR_TO_DATE(NULLIF(@purchase, ''), '%Y-%m-%d %H:%i:%s'),
    order_approved_at =
        STR_TO_DATE(NULLIF(@approved, ''), '%Y-%m-%d %H:%i:%s'),
    order_delivered_carrier_date =
        STR_TO_DATE(NULLIF(@carrier, ''), '%Y-%m-%d %H:%i:%s'),
    order_delivered_customer_date =
        STR_TO_DATE(NULLIF(@delivered, ''), '%Y-%m-%d %H:%i:%s'),
    order_estimated_delivery_date =
        STR_TO_DATE(NULLIF(@estimated, ''), '%Y-%m-%d %H:%i:%s');
select count(*) from orders;
select * from orders;

# olist_Products dataset --3
CREATE TABLE products (
    product_id VARCHAR(50),
    product_category_name VARCHAR(100),
    product_name_length INT,
    product_description_length INT,
    product_photos_qty INT,
    product_weight_g INT,
    product_length_cm INT,
    product_height_cm INT,
    product_width_cm INT
);
DESCRIBE products;
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_products_dataset.csv'
INTO TABLE products
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    product_id,
    product_category_name,
    @name_length,
    @description_length,
    @photos_qty,
    @weight,
    @length,
    @height,
    @width
)
SET
    product_name_length = NULLIF(@name_length, ''),
    product_description_length = NULLIF(@description_length, ''),
    product_photos_qty = NULLIF(@photos_qty, ''),
    product_weight_g = NULLIF(@weight, ''),
    product_length_cm = NULLIF(@length, ''),
    product_height_cm = NULLIF(@height, ''),
    product_width_cm = NULLIF(@width, '');
select * from products;
select count(*) from products;


# olist_Seller Dataset --3
CREATE TABLE sellers (
    seller_id VARCHAR(50),
    seller_zip_code_prefix INT,
    seller_city VARCHAR(100),
    seller_state VARCHAR(10)
);
DESCRIBE sellers;

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_sellers_dataset.csv'
INTO TABLE sellers
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
select * from sellers;
select count(*)  from sellers;

#olist_order_items dataset -- 4
CREATE TABLE order_items (
    order_id VARCHAR(50),
    order_item_id INT,
    product_id VARCHAR(50),
    seller_id VARCHAR(50),
    shipping_limit_date DATETIME,
    price DECIMAL(10,2),
    freight_value DECIMAL(10,2)
);
DESCRIBE order_items;
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_order_items_dataset.csv'
INTO TABLE order_items
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
select * from order_items;
select count(order_id) from  order_items;

# olist_order_payment dataset -- 5
CREATE TABLE order_payments (
    order_id VARCHAR(50),
    payment_sequential INT,
    payment_type VARCHAR(50),
    payment_installments INT,
    payment_value DECIMAL(10,2)
);
DESCRIBE order_payments;
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_order_payments_dataset.csv'
INTO TABLE order_payments
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
select * from order_payments;
select count(*) from order_payments;

# olist_order_reviews_stagging dataset --6
CREATE TABLE order_reviews_staging (
    review_id TEXT,
    order_id TEXT,
    review_score TEXT,
    review_comment_title TEXT,
    review_comment_message TEXT,
    review_creation_date TEXT,
    review_answer_timestamp TEXT
);
DESCRIBE order_reviews;
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_order_reviews_dataset.csv'
INTO TABLE order_reviews_staging
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
SELECT COUNT(*) FROM order_reviews_staging;
SELECT * FROM order_reviews_staging LIMIT 5;

# olist_geolocation dataset -- 7
CREATE TABLE geolocation (
    geolocation_zip_code_prefix INT,
    geolocation_lat DECIMAL(10,6),
    geolocation_lng DECIMAL(10,6),
    geolocation_city VARCHAR(100),
    geolocation_state VARCHAR(10)
);
DESCRIBE geolocation;

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_geolocation_dataset.csv'
INTO TABLE geolocation
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
ESCAPED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
SELECT COUNT(*) FROM geolocation;
SELECT
    geolocation_lat,
    geolocation_lng
FROM geolocation
LIMIT 5;

#olist_prooduct_category_translation dataset -- 8
CREATE TABLE product_category_translation (
    product_category_name VARCHAR(100),
    product_category_name_english VARCHAR(100)
);

DESCRIBE product_category_translation;
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/product_category_name_translation.csv'
INTO TABLE product_category_translation
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
SELECT COUNT(*) FROM product_category_translation;
SELECT * FROM product_category_translation LIMIT 10;

select  * from customers; 
select  * from geolocation;
select  * from order_items;
select  * from order_payments;
select  * from order_reviews_staging;
select  * from orders;
select  * from product_category_translation;
select  * from products;
select  * from sellers; 


# -- 1) WEEKDAY VS WEEKEND (ORDER_PURCHASE_TIMESTAMP) PAYMENT STATISTICS ....
 with order_day as
 (
select order_id,dayofweek((order_purchase_timestamp))as day ,
				case  when dayofweek(order_purchase_timestamp) in(1,7) then "Weekend"
									else "Weekday" 
									end as Weekend_vs_Weekday
									from orders) 
							 select Weekend_vs_Weekday,count(distinct o.order_id) as total_orders,
									 sum(p.payment_value) as total_payment_values,
										avg(p.payment_value) as avg_payment
											from order_day as o join order_payments as p on 
											o.order_id = p.order_id group by o.Weekend_vs_Weekday;
	
	
#-- 2) NUMBER OF ORDERS WITH REVIEW SCORE 5 AND PAYMENT TYPE AS CREDIT CARD ... 
select * from order_payments ;
select count(distinct o.order_id) as total_orders from order_payments as p 
inner join order_reviews_staging as o on o.order_id = p.order_id 
where payment_type="credit_card" and o.review_score=5;

select count(distinct o.order_id) as total_orders from order_payments as p 
inner join order_reviews_staging as o on o.order_id = p.order_id 
group by payment_type,review_score having payment_type="credit_card" and o.review_score=5;


#-- 3) AVERAGE NUMBER OF DAYS TAKEN FOR ORDER_DELIVERED_CUSTOMER_DATE FOR PET_SHOP  
select * from orders;
select * from order_items;
select * from products;  # Datatediff = Difference between days 
with delivery_dates as 
(select o.order_id,datediff(order_delivered_customer_date,order_purchase_timestamp) as Delivery_days  from orders o
join order_items i on o.order_id = i.order_id 
join products p on i.product_id = p.product_id 
where p.product_category_name = "pet_shop" and o.order_delivered_customer_date is not null ) 
select avg(Delivery_days) as avg_delivary_days_for_pet_shop from delivery_dates ;


#-- 4)AVERAGE PRICE AND PAYMENT VALUES FROM CUSTOMER OF SAO PAULO CITY ---
-- AVG_PRICE_FOR_SAO_PAULO --
with city_price as (select avg(i.price) as avg_price_for_sao_paulo  from customers c 
join orders o on c.customer_id = o.customer_id
join order_items i on o.order_id = i.order_id
where c.customer_city = "São Paulo")
select avg_price_for_sao_paulo  from city_price;
 -- AVG_PAYMENT_VALUES_FOR_SAO_PAULO
with city_payment as (select avg(p.payment_value) as avg_payment_values_for_sao_paulo from customers c 
join orders o on c.customer_id = o.customer_id
join order_payments p on o.order_id = p.order_id where c.customer_city = "São Paulo")
select avg_payment_values_for_sao_paulo from city_payment;
-- COMBING BOTH AVG_PRICE AND AVG_PAYMENT_VALUES INTO ONE QUERY -- 
with city_price as (select avg(i.price) as avg_price_for_sao_paulo  from customers c 
join orders o on c.customer_id = o.customer_id
join order_items i on o.order_id = i.order_id
where c.customer_city = "São Paulo"),
city_payment as 
(select avg(p.payment_value) as avg_payment_values_for_sao_paulo from customers c 
join orders o on c.customer_id = o.customer_id
join order_payments p on o.order_id = p.order_id 
where c.customer_city = "São Paulo")
select * from city_price cross join city_payment;


#-- RELATION BETWEEN SHIPPING DAYS(ORDER_DELIVERED_CUSTOMER_DATE - ORDER_PURCHASE_TIMESTAMP) VSREVIEW SCORE --
select * from orders;
select * from order_reviews_staging;
with shipping as (
select o.order_id,r.review_score,datediff(order_delivered_customer_date,order_purchase_timestamp) as delivery_days from orders o join 
order_reviews_staging r on o.order_id =r.order_id where order_delivered_customer_date is not null) 
select review_score,count(order_id) as Total_orders , avg(delivery_days) as Avg_delivery_days from shipping
group by review_score order by review_score asc;




