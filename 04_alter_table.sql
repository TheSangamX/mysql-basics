USE shop_db;

DROP TABLE IF EXISTS employees, staff;

CREATE TABLE staff (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    phone VARCHAR(15),
    city VARCHAR(50)
);

RENAME TABLE staff TO employees;

ALTER TABLE employees ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees DROP COLUMN is_active;

ALTER TABLE employees MODIFY COLUMN name VARCHAR(150);
ALTER TABLE employees CHANGE COLUMN city location VARCHAR(100);

ALTER TABLE employees MODIFY COLUMN phone VARCHAR(15) FIRST;
ALTER TABLE employees MODIFY COLUMN phone VARCHAR(15) AFTER name;

DESCRIBE employees;

DROP TABLE employees;
