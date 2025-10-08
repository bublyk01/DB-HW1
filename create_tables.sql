DROP DATABASE IF EXISTS HW1;
CREATE DATABASE HW1;
USE HW1;

CREATE TABLE customers (
  customer_id INT PRIMARY KEY AUTO_INCREMENT,
  customer_name VARCHAR(20)
);

CREATE TABLE product (
  product_id INT PRIMARY KEY AUTO_INCREMENT,
  product VARCHAR(10),
  price DECIMAL(10,2)
);

CREATE TABLE phone (
  phone_id INT PRIMARY KEY AUTO_INCREMENT,
  phone_number VARCHAR(12)
);

CREATE TABLE location (
  location_id INT PRIMARY KEY AUTO_INCREMENT,
  place VARCHAR(20)
);

CREATE TABLE orders (
  order_id INT PRIMARY KEY AUTO_INCREMENT,
  customer_id INT,
  product_id INT,
  order_date DATE,
  quantity INT,
  unit_price DECIMAL(10,2),
  total_amount DECIMAL(12,2) AS (quantity * unit_price) STORED,
  phone_id INT,
  location_id INT,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
  FOREIGN KEY (product_id) REFERENCES product(product_id),
  FOREIGN KEY (phone_id) REFERENCES phone(phone_id),
  FOREIGN KEY (location_id) REFERENCES location(location_id)
);

-- test query which shows everything
SELECT
  o.order_id, o.order_date, o.quantity, o.total_amount,
  c.customer_name,
  pr.product, pr.price,
  ph.phone_number,
  l.place
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
JOIN product pr ON pr.product_id  = o.product_id
JOIN phone ph ON ph.phone_id  = o.phone_id
JOIN location l ON l.location_id = o.location_id;
