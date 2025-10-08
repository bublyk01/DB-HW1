USE HW1;

WITH higher_orders AS (
  SELECT o1.*
  FROM orders o1
  JOIN location l ON l.location_id = o1.location_id
  WHERE l.place = 'Kyiv'
)
SELECT
  c.customer_id,
  c.customer_name,
  (SELECT MIN(o2.order_date)
   FROM orders o2
   WHERE o2.customer_id = c.customer_id) AS first_order_date,
  AVG(hro.total_amount) AS avg_order_value,
  SUM(hro.quantity) AS total_units
FROM higher_orders hro
JOIN customers c ON c.customer_id = hro.customer_id
JOIN product pr ON pr.product_id  = hro.product_id
JOIN phone ph ON ph.phone_id  = hro.phone_id
JOIN location l ON l.location_id = hro.location_id
GROUP BY c.customer_id, c.customer_name
HAVING AVG(hro.total_amount) > (SELECT AVG(total_amount) FROM higher_orders)
ORDER BY avg_order_value DESC
LIMIT 3;
