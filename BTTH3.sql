CREATE DATABASE book_worm_3;
USE book_worm_3;

CREATE TABLE authors(
      authors_id INT PRIMARY KEY AUTO_INCREMENT,
      full_name VARCHAR(255) NOT NULL,
      birth_year INT NOT NULL,
      nationality VARCHAR(255)
);

CREATE TABLE books(
	books_id INT PRIMARY KEY AUTO_INCREMENT,
    books_name VARCHAR(255) NOT NULL,
    category VARCHAR(255),
	author_id INT,
    price DECIMAL(10, 2) DEFAULT 0 CHECK (price > 0),
    publish_year INT NOT NULL,
	FOREIGN KEY (author_id) REFERENCES authors( authors_id)
);

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL, 
    phone VARCHAR(20) UNIQUE NOT NULL, 
    registration_date DATE DEFAULT (CURRENT_DATE) 
);

INSERT INTO authors( full_name, birth_year, nationality)  VALUES
('Conan Doyle', 1859, 'British'),
('Dale Carnegie', 1888, 'American'),
('Nguyễn Nhật Ánh', 1955, 'Vietnamese');

INSERT INTO books (books_name, category, author_id, price, publish_year) VALUES 
('Sherlock Holmes: Chiếc nhẫn tình cờ', 'Trinh thám', 1, 90000, 1887),
('Sherlock Holmes: Con chó của dòng họ Baskerville', 'Trinh thám', 1, 150000, 1902),
('Đắc Nhân Tâm', 'Kỹ năng', 2, 85000, 1936),
('Quẳng gánh lo đi và vui sống', 'Kỹ năng', 2, 95000, 1948),
('Cho tôi xin một vé đi tuổi thơ', 'Văn học', 3, 70000, 2008),
('Mắt biếc', 'Văn học', 3, 110000, 1990),
('Tôi thấy hoa vàng trên cỏ xanh', 'Văn học', 3, 125000, 2010),
('Kính vạn hoa', 'Văn học', 3, 50000, 1995);

INSERT INTO customers (full_name, email, phone) VALUES 
('Nguyễn Văn A', 'anguyen@email.com', '0912345678'),
('Trần Thị B', 'btran@email.com', '0987654321'),
('Lê Văn C', 'cle@email.com', '0905556667'),
('Phạm Minh D', 'dpham@email.com', '0944443332'),
('Hoàng Anh E', 'ehoang@email.com', '0333222111');


SELECT books_name, category, price 
FROM books 
WHERE category = 'Trinh thám' AND price < 100000;

SELECT full_name, email 
FROM customers 
WHERE email LIKE 'btran@email.com';

SELECT books_name, price 
FROM books 
ORDER BY price DESC 
LIMIT 3;


SET SQL_SAFE_UPDATES = 0;

UPDATE books 
SET price = price * 0.9 
WHERE publish_year < 2020;