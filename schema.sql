CREATE DATABASE Order_analysis;
USE Order_analysis;

CREATE TABLE customers(
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(20),
    city VARCHAR(20)
);

CREATE TABLE restaurants(
    restaurant_id INT PRIMARY KEY,
    restaurant_name VARCHAR(20),
    city VARCHAR(20)
);

CREATE TABLE orders(
    order_id INT PRIMARY KEY,
    customer_id INT,
    restaurant_id INT,
    order_time TIME,
    delivery_promised_time TIME,
    FOREIGN KEY(customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY(restaurant_id) REFERENCES restaurants(restaurant_id)
);

CREATE TABLE deliveries(
    delivery_id INT PRIMARY KEY,
    order_id INT,
    delivery_time TIME,
    delivery_partner VARCHAR(20),
    FOREIGN KEY(order_id) REFERENCES orders(order_id)
);
