USE shop_db;

SELECT COUNT(*) AS total_customers FROM customers;
SELECT MIN(price) AS cheapest, MAX(price) AS costliest FROM products;
SELECT SUM(quantity) AS items_sold FROM orders;
SELECT AVG(price) AS avg_price FROM products;

SELECT name, LENGTH(name) AS name_length FROM customers;
SELECT UPPER(name) AS upper_name, LOWER(city) AS lower_city FROM customers;
SELECT CONCAT(name, ' <', email, '>') AS contact FROM customers;

SELECT NOW();
SELECT name, YEAR(date_of_birth) AS birth_year, MONTH(date_of_birth) AS birth_month FROM customers;
SELECT name, TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) AS age FROM customers;
SELECT id, DATEDIFF(CURDATE(), order_date) AS days_since_order FROM orders;

SELECT price, ROUND(price) AS rounded, FLOOR(price) AS floored, CEIL(price) AS ceiled FROM products;
SELECT id, MOD(id, 2) AS remainder FROM products;

SELECT name, IF(in_stock, 'Available', 'Out of stock') AS status FROM products;
