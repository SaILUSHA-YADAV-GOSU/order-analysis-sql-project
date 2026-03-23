SELECT * FROM customers WHERE customer_name IS NULL;
SELECT * FROM restaurants WHERE restaurant_name IS NULL;
SELECT * FROM deliveries WHERE delivery_partner IS NULL;

SET sql_safe_updates = 0;

UPDATE customers
SET customer_name = 'Unknown name'
WHERE customer_name IS NULL;

UPDATE restaurants
SET restaurant_name = 'Unknown restaurant'
WHERE restaurant_name IS NULL;

ALTER TABLE deliveries
ADD COLUMN quality_status VARCHAR(20);

UPDATE deliveries
SET quality_status = 'Needs_review'
WHERE delivery_partner IS NULL;
