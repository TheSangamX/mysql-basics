USE shop_db;

DROP TABLE IF EXISTS old_customers;

CREATE TABLE old_customers (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(50)
);

INSERT INTO old_customers VALUES
(101, 'Vikram Rao', 'Hyderabad'),
(102, 'Sneha Patil', 'Pune'),
(103, 'Anita Desai', 'Mumbai');

SELECT name FROM customers
UNION
SELECT name FROM old_customers;

SELECT name FROM customers
UNION ALL
SELECT name FROM old_customers;

SELECT name, city, 'Current' AS status FROM customers
UNION
SELECT name, city, 'Old' AS status FROM old_customers
ORDER BY name;

DROP TABLE old_customers;
