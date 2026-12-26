USE shop_db;

DROP TRIGGER IF EXISTS after_customer_insert;
DROP TRIGGER IF EXISTS after_price_update;
DROP TABLE IF EXISTS customer_log, price_log;

CREATE TABLE customer_log (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    name VARCHAR(100),
    created_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE price_log (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT,
    old_price DECIMAL(10, 2),
    new_price DECIMAL(10, 2),
    changed_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER $$

CREATE TRIGGER after_customer_insert
AFTER INSERT ON customers
FOR EACH ROW
BEGIN
    INSERT INTO customer_log (customer_id, name)
    VALUES (NEW.id, NEW.name);
END$$

CREATE TRIGGER after_price_update
AFTER UPDATE ON products
FOR EACH ROW
BEGIN
    IF OLD.price != NEW.price THEN
        INSERT INTO price_log (product_id, old_price, new_price)
        VALUES (NEW.id, OLD.price, NEW.price);
    END IF;
END$$

DELIMITER ;

INSERT INTO customers (name, email, city) VALUES ('Ritika Jain', 'ritika@example.com', 'Jaipur');
SELECT * FROM customer_log;
DELETE FROM customers WHERE email = 'ritika@example.com';

UPDATE products SET price = 899 WHERE id = 1;
UPDATE products SET price = 799 WHERE id = 1;
SELECT * FROM price_log;

DROP TRIGGER after_customer_insert;
DROP TRIGGER after_price_update;
DROP TABLE customer_log, price_log;
