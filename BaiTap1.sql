CREATE DATABASE book_worm;
USE book_worm;
CREATE TABLE authors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    birth_year INT,
    nationality VARCHAR(100)
);
CREATE TABLE books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    book_name VARCHAR(200) NOT NULL,
    category VARCHAR(100),
    author_id INT,
    price DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK (price >= 0),
    publish_year INT,
    
    FOREIGN KEY (author_id) REFERENCES authors(id)
);
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(150) UNIQUE,
    phone VARCHAR(20) UNIQUE,
    registration_date DATE DEFAULT (CURRENT_DATE)
);
INSERT INTO authors (full_name, birth_year, nationality) VALUES
('Nguyen Nhat Anh', 1955, 'Vietnam'),
('J.K. Rowling', 1965, 'UK'),
('Haruki Murakami', 1949, 'Japan');
INSERT INTO books (book_name, category, author_id, price, publish_year) VALUES
('Mat Biec', 'Novel', 1, 50000, 1990),
('Harry Potter', 'Fantasy', 2, 150000, 1997),
('Norwegian Wood', 'Novel', 3, 120000, 1987);
INSERT INTO customers (full_name, email, phone) VALUES
('Tran Van A', 'a@gmail.com', '0123456789'),
('Le Thi B', 'b@gmail.com', '0987654321'),
('Pham Van C', 'c@gmail.com', '0111222333');
SELECT * FROM authors;
SELECT * FROM books;
SELECT * FROM customers;