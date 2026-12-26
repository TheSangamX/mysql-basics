USE shop_db;

SELECT customers.name, orders.id AS order_id, orders.order_date
FROM customers
INNER JOIN orders ON customers.id = orders.customer_id;

-- customers without orders also show up
SELECT customers.name, orders.id AS order_id
FROM customers
LEFT JOIN orders ON customers.id = orders.customer_id;

-- products that were never ordered also show up
SELECT orders.id AS order_id, products.name AS product
FROM orders
RIGHT JOIN products ON orders.product_id = products.id;

SELECT c.name AS customer, p.name AS product, o.quantity, o.quantity * p.price AS total
FROM orders o
INNER JOIN customers c ON o.customer_id = c.id
INNER JOIN products p ON o.product_id = p.id
ORDER BY total DESC;

-- self join
SELECT a.name AS customer, b.name AS referred_by
FROM customers a
LEFT JOIN customers b ON a.referred_by = b.id;
