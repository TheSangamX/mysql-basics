USE shop_db;

SHOW INDEXES FROM customers;

CREATE INDEX idx_city ON customers(city);
SELECT * FROM customers WHERE city = 'Mumbai';
EXPLAIN SELECT * FROM customers WHERE city = 'Mumbai';

CREATE INDEX idx_category_price ON products(category, price);
SELECT * FROM products WHERE category = 'Electronics' AND price > 1000;
EXPLAIN SELECT * FROM products WHERE category = 'Electronics' AND price > 1000;

DROP INDEX idx_city ON customers;
DROP INDEX idx_category_price ON products;
