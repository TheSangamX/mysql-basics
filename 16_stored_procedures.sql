USE shop_db;

DROP PROCEDURE IF EXISTS add_customer;
DROP PROCEDURE IF EXISTS get_customer_orders;

DELIMITER $$

CREATE PROCEDURE add_customer(
    IN p_name VARCHAR(100),
    IN p_email VARCHAR(100),
    IN p_city VARCHAR(50)
)
BEGIN
    INSERT INTO customers (name, email, city)
    VALUES (p_name, p_email, p_city);
END$$

CREATE PROCEDURE get_customer_orders(IN p_customer_id INT)
BEGIN
    SELECT o.id, p.name AS product, o.quantity, o.order_date
    FROM orders o
    INNER JOIN products p ON o.product_id = p.id
    WHERE o.customer_id = p_customer_id;
END$$

DELIMITER ;

CALL get_customer_orders(4);

CALL add_customer('Ishaan Roy', 'ishaan@example.com', 'Kolkata');
SELECT * FROM customers WHERE email = 'ishaan@example.com';
DELETE FROM customers WHERE email = 'ishaan@example.com';

SHOW PROCEDURE STATUS WHERE Db = 'shop_db';

DROP PROCEDURE add_customer;
DROP PROCEDURE get_customer_orders;
