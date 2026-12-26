USE shop_db;

SELECT name, price
FROM products
WHERE price > (SELECT AVG(price) FROM products);

SELECT name
FROM customers
WHERE id IN (SELECT customer_id FROM orders WHERE quantity > 2);

SELECT name
FROM products
WHERE id NOT IN (SELECT product_id FROM orders);

SELECT name, price, (SELECT ROUND(AVG(price), 2) FROM products) AS avg_price
FROM products;

SELECT category, avg_price
FROM (
    SELECT category, AVG(price) AS avg_price
    FROM products
    GROUP BY category
) AS category_prices
WHERE avg_price < 1000;
