USE shop_db;

SELECT * FROM customers;
SELECT name, email FROM customers;
SELECT DISTINCT category FROM products;

SELECT * FROM customers WHERE city = 'Mumbai';
SELECT * FROM customers WHERE gender != 'Female';
SELECT * FROM products WHERE price > 1000;
SELECT * FROM products WHERE price <= 500;

SELECT * FROM customers WHERE city IS NULL;
SELECT * FROM customers WHERE date_of_birth IS NOT NULL;

SELECT * FROM products WHERE price BETWEEN 500 AND 1500;
SELECT * FROM customers WHERE city IN ('Pune', 'Delhi');

SELECT * FROM customers WHERE name LIKE 'A%';
SELECT * FROM customers WHERE name LIKE '%a';
SELECT * FROM customers WHERE name LIKE '_a%';

SELECT * FROM products WHERE category = 'Electronics' AND price < 2000;
SELECT * FROM products WHERE category = 'Home' OR category = 'Stationery';
SELECT * FROM products WHERE NOT category = 'Electronics';

SELECT * FROM products ORDER BY price DESC;
SELECT * FROM customers ORDER BY city, name;

SELECT * FROM products ORDER BY price DESC LIMIT 3;
SELECT * FROM products ORDER BY id LIMIT 3 OFFSET 3;
