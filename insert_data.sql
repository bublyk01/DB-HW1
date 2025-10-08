USE HW1;

INSERT INTO customers (customer_name) VALUES
('Alice Brown'), ('Bob Carter'), ('Charlie Davis'), ('Diana Evans'), ('Ethan Frost');

INSERT INTO product (product, price) VALUES
('Laptop',1200), ('Phone',800), ('Tablet',600), ('Headset',150), ('Monitor',300);

INSERT INTO phone (phone_number) VALUES
('380501112233'), ('380671234567'), ('380931112244'), ('380991223344'), ('380631556677');

INSERT INTO location (place) VALUES ('Kyiv'), ('Lviv'), ('Odesa'), ('Kharkiv'), ('Dnipro');

INSERT INTO orders (customer_id, product_id, order_date, quantity, unit_price, phone_id, location_id) VALUES
(1, 1, '2025-10-01', 1, 1200.00, 1, 1),
(2, 2, '2025-10-02', 2,  800.00, 2, 2),
(3, 3, '2025-10-03', 1,  600.00, 3, 3),
(4, 4, '2025-10-04', 3,  150.00, 4, 4),
(5, 5, '2025-10-05', 1,  300.00, 5, 5),
(1, 2, '2025-10-06', 1,  800.00, 1, 1),
(2, 5, '2025-10-07', 2,  300.00, 2, 2),
(3, 4, '2025-10-08', 2,  150.00, 3, 3),
(4, 3, '2025-10-09', 1,  600.00, 4, 4),
(5, 1, '2025-10-10', 1, 1200.00, 5, 5),
(1, 3, '2025-10-09', 1,  600.00, 1, 3),
(2, 1, '2025-10-10', 1, 1200.00, 2, 2),
(3, 4, '2025-10-11', 1,  150.00, 3, 4),
(4, 5, '2025-10-12', 1,  300.00, 4, 5),
(5, 2, '2025-10-13', 1,  800.00, 5, 3),
(2, 1, '2025-10-14', 2, 1200.00, 2, 1),
(4, 2, '2025-10-15', 3,  800.00, 4, 1),
(1, 3, '2025-10-16', 1,  600.00, 1, 1);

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
