USE shop_db;

DROP TABLE IF EXISTS books, authors;

CREATE TABLE authors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    author_id INT,
    CONSTRAINT fk_author FOREIGN KEY (author_id) REFERENCES authors(id)
);

INSERT INTO authors (name) VALUES ('R. K. Narayan'), ('Ruskin Bond');

INSERT INTO books (title, author_id) VALUES
('Malgudi Days', 1),
('The Guide', 1),
('The Blue Umbrella', 2);

-- fails because author 99 does not exist
-- INSERT INTO books (title, author_id) VALUES ('Unknown', 99);

ALTER TABLE books DROP FOREIGN KEY fk_author;
ALTER TABLE books
ADD CONSTRAINT fk_author FOREIGN KEY (author_id) REFERENCES authors(id) ON DELETE CASCADE;

DELETE FROM authors WHERE id = 1;
SELECT * FROM books;

ALTER TABLE books DROP FOREIGN KEY fk_author;
ALTER TABLE books
ADD CONSTRAINT fk_author FOREIGN KEY (author_id) REFERENCES authors(id) ON DELETE SET NULL;

DELETE FROM authors WHERE id = 2;
SELECT * FROM books;

DROP TABLE books, authors;
