SELECT customer_id, restaurant_id, order_time, COUNT(*) AS order_count
FROM orders
GROUP BY customer_id, restaurant_id, order_time
HAVING COUNT(*) > 1;

SELECT o.order_id
FROM orders o
LEFT JOIN deliveries d ON o.order_id = d.order_id
WHERE d.order_id IS NULL;

SELECT o.order_id, o.delivery_promised_time, d.delivery_time
FROM orders o
JOIN deliveries d ON o.order_id = d.order_id
WHERE o.delivery_promised_time < d.delivery_time;

SELECT COUNT(*) AS late_deliveries
FROM orders o
JOIN deliveries d ON o.order_id = d.order_id
WHERE o.delivery_promised_time < d.delivery_time;

SELECT o.order_id, c.customer_name, c.city
FROM orders o
JOIN deliveries d ON o.order_id = d.order_id
JOIN customers c ON c.customer_id = o.customer_id
WHERE o.delivery_promised_time < d.delivery_time;

SELECT c.city, COUNT(*) AS issue_count
FROM orders o
JOIN deliveries d ON o.order_id = d.order_id
JOIN customers c ON c.customer_id = o.customer_id
WHERE d.delivery_partner IS NULL
   OR o.delivery_promised_time < d.delivery_time
GROUP BY c.city;

SELECT DISTINCT r.restaurant_name
FROM orders o
JOIN deliveries d ON o.order_id = d.order_id
JOIN restaurants r ON r.restaurant_id = o.restaurant_id
WHERE o.delivery_promised_time < d.delivery_time;
