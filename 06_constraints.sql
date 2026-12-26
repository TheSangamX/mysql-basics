USE shop_db;

DROP TABLE IF EXISTS members;

CREATE TABLE members (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    age INT,
    plan VARCHAR(20)
);

ALTER TABLE members MODIFY COLUMN name VARCHAR(100) NOT NULL;
ALTER TABLE members ADD CONSTRAINT unique_email UNIQUE (email);
ALTER TABLE members ADD CONSTRAINT chk_age CHECK (age >= 18);
ALTER TABLE members ALTER COLUMN plan SET DEFAULT 'Basic';
ALTER TABLE members AUTO_INCREMENT = 1000;

INSERT INTO members (name, email, age) VALUES
('Nikhil', 'nikhil@example.com', 24),
('Tara', 'tara@example.com', 31);

-- fails because of chk_age
-- INSERT INTO members (name, email, age) VALUES ('Dev', 'dev@example.com', 15);

SELECT * FROM members;
SHOW CREATE TABLE members;

ALTER TABLE members DROP CHECK chk_age;
ALTER TABLE members DROP INDEX unique_email;

DROP TABLE members;
