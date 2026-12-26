USE shop_db;

SELECT city, COUNT(*) AS total_customers
FROM customers
WHERE city IS NOT NULL
GROUP BY city;

SELECT category, COUNT(*) AS total_products, ROUND(AVG(price), 2) AS avg_price
FROM products
GROUP BY category;

SELECT category, ROUND(AVG(price), 2) AS avg_price
FROM products
GROUP BY category
HAVING AVG(price) > 1000;

SELECT customer_id, COUNT(*) AS total_orders
FROM orders
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT category, COUNT(*) AS total_products
FROM products
GROUP BY category WITH ROLLUP;
