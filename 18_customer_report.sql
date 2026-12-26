USE shop_db;

DROP VIEW IF EXISTS customer_sales;

CREATE VIEW customer_sales AS
SELECT c.id, c.name, c.city, COUNT(o.id) AS total_orders, SUM(o.quantity * p.price) AS total_spent
FROM customers c
INNER JOIN orders o ON c.id = o.customer_id
INNER JOIN products p ON o.product_id = p.id
GROUP BY c.id, c.name, c.city;

SELECT
    name,
    city,
    total_orders,
    total_spent,
    IF(total_spent > (SELECT AVG(total_spent) FROM customer_sales), 'High value', 'Regular') AS customer_type
FROM customer_sales
ORDER BY total_spent DESC;

-- customers who have not ordered yet
SELECT name, email
FROM customers
WHERE id NOT IN (SELECT customer_id FROM orders);

DROP VIEW customer_sales;