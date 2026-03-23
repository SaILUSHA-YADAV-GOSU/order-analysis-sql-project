ALTER TABLE orders
ADD CONSTRAINT unique_order_constraint
UNIQUE (customer_id, restaurant_id, order_time);

ALTER TABLE customers
MODIFY customer_name VARCHAR(20) NOT NULL;
