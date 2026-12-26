USE shop_db;

DROP TABLE IF EXISTS accounts;

CREATE TABLE accounts (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    balance DECIMAL(10, 2)
);

INSERT INTO accounts VALUES
(1, 'Aarav', 5000),
(2, 'Sneha', 3000);

SET autocommit = 0;

UPDATE accounts SET balance = balance - 1000 WHERE id = 1;
UPDATE accounts SET balance = balance + 1000 WHERE id = 2;
COMMIT;
SELECT * FROM accounts;

UPDATE accounts SET balance = 0 WHERE id = 1;
SELECT * FROM accounts;
ROLLBACK;
SELECT * FROM accounts;

SET autocommit = 1;

DROP TABLE accounts;
