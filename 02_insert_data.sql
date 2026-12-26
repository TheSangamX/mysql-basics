USE shop_db;

INSERT INTO customers VALUES
(1, 'Aarav Mehta', 'aarav@example.com', 'Male', '1998-04-12', 'Mumbai', NULL, DEFAULT);

INSERT INTO customers (name, email, gender, date_of_birth, city, referred_by) VALUES
('Sneha Patil', 'sneha@example.com', 'Female', '1995-09-23', 'Pune', 1),
('Rohan Das', 'rohan@example.com', 'Male', '2001-01-30', 'Kolkata', 1),
('Fatima Shaikh', 'fatima@example.com', 'Female', '1992-07-08', 'Mumbai', 2),
('Karan Singh', 'karan@example.com', 'Male', NULL, 'Delhi', NULL),
('Priya Nair', 'priya@example.com', 'Female', '1999-12-17', 'Kochi', 2),
('Alex Dsouza', 'alex@example.com', 'Other', '1997-03-05', 'Mumbai', 1),
('Meera Joshi', 'meera@example.com', 'Female', '2000-06-21', NULL, NULL);

INSERT INTO products (name, category, price) VALUES
('Wireless Mouse', 'Electronics', 799.00),
('Keyboard', 'Electronics', 1499.50),
('Headphones', 'Electronics', 2999.00),
('Notebook', 'Stationery', 120.00),
('Gel Pen Pack', 'Stationery', 150.75),
('Water Bottle', 'Home', 499.00),
('Desk Lamp', 'Home', 1299.00);

INSERT INTO products (name, category, price, in_stock) VALUES
('Office Chair', 'Furniture', 7499.00, FALSE);

INSERT INTO orders (customer_id, product_id, quantity, order_date) VALUES
(1, 1, 1, '2026-10-03'),
(1, 4, 5, '2026-10-03'),
(2, 3, 1, '2026-10-11'),
(2, 6, 2, '2026-11-02'),
(3, 2, 1, '2026-11-05'),
(4, 7, 1, '2026-11-09'),
(4, 3, 2, '2026-11-20'),
(4, 5, 3, '2026-12-01'),
(6, 1, 1, '2026-12-04'),
(7, 4, 10, '2026-12-10');

SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
