USE shop_db;

DROP TABLE IF EXISTS cart;

CREATE TABLE cart (
    id INT AUTO_INCREMENT PRIMARY KEY,
    item VARCHAR(100),
    price DECIMAL(10, 2),
    quantity INT
);

INSERT INTO cart (item, price, quantity) VALUES
('Mouse', 799, 1),
('Notebook', 120, 4),
('Bottle', 499, 1),
('Lamp', 1299, 1),
('Pen', 20, 10);

UPDATE cart SET quantity = 2 WHERE id = 1;
UPDATE cart SET item = 'Steel Bottle', price = 549 WHERE id = 3;
UPDATE cart SET price = price + 10 WHERE id IN (2, 5);
SELECT * FROM cart;

-- check the row before deleting it
SELECT * FROM cart WHERE id = 4;
DELETE FROM cart WHERE id = 4;
SELECT * FROM cart;

TRUNCATE TABLE cart;
SELECT COUNT(*) FROM cart;

DROP TABLE cart;
