USE shop_db;

DROP VIEW IF EXISTS costly_products, order_details;

CREATE VIEW costly_products AS
SELECT id, name, price
FROM products
WHERE price > 1000;

SELECT * FROM costly_products;

UPDATE products SET price = 1100 WHERE id = 1;
SELECT * FROM costly_products;
UPDATE products SET price = 799 WHERE id = 1;

CREATE VIEW order_details AS
SELECT o.id, c.name AS customer, p.name AS product, o.quantity * p.price AS total
FROM orders o
INNER JOIN customers c ON o.customer_id = c.id
INNER JOIN products p ON o.product_id = p.id;

SELECT customer, SUM(total) AS total_spent
FROM order_details
GROUP BY customer
ORDER BY total_spent DESC;

DROP VIEW costly_products, order_details;
