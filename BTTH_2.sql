CREATE DATABASE bookworm_db;
USE bookworm_db;


DROP TABLE books;
DROP TABLE authors;
DROP TABLE customers;

CREATE TABLE authors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    birth_year INT NOT NULL,
    nationality VARCHAR(100)
);

CREATE TABLE books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    book_name VARCHAR(255) NOT NULL,
    category VARCHAR(100),
    author_id INT,
    price DECIMAL(10, 2) NOT NULL DEFAULT 0 CHECK (price >= 0),
    publish_year INT,
    FOREIGN KEY (author_id) REFERENCES authors(id) 
);

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20) UNIQUE NOT NULL,
    registration_date DATE DEFAULT (CURRENT_DATE)
);

INSERT INTO authors (full_name, birth_year, nationality)
VALUES 
('Nguyễn Nhật Ánh', 1955, 'Việt Nam'),
('Conan Doyle', 1859, 'Anh'),
('Dale Carnegie', 1888, 'Mỹ');

INSERT INTO books (book_name, category, author_id, price, publish_year) 
VALUES 
('Cho tôi xin một vé đi tuổi thơ', 'Văn học', 1, 100000, 2008),
('Mắt biếc', 'Văn học', 1, 120000, 1990),
('Kính vạn hoa', 'Văn học', 1, 250000, 1995),
('Sherlock Holmes', 'Trinh thám', 2, 150000, 1887),
('Thung lũng khủng khiếp', 'Trinh thám', 2, 110000, 1915),
('Con chó của dòng họ Baskerville', 'Trinh thám', 2, 130000, 1902),
('Đắc nhân tâm', 'Kỹ năng', 3, 80000, 1936),
('Quẳng gánh lo đi và vui sống', 'Kỹ năng', 3, 95000, 1944);

INSERT INTO customers (full_name, email, phone) 
VALUES 
('Nguyễn Văn A', 'a@gmail.com', '0901234567'),
('Trần Thị B', 'b@gmail.com', '0907654321'),
('Lê Văn C', 'c@gmail.com', '0988888888'),
('Phạm Thị D', 'dgmail.com', '0977777777'),
('Hoàng Văn E', 'egmail.com', '0966666666');

INSERT INTO customers (full_name, email, phone)
VALUES 
('TRẦN VĂN F', 'a@gmail.com', '0123456789');

-- Khi chạy lệnh này thì sẽ báo lỗi Duplicate entry. Vì khi tạo bảng customers em đã thiết lập ràng buộc UNIQUE cho email vì thế không thể một email không thể sử dụng cho nhiều khách hàng