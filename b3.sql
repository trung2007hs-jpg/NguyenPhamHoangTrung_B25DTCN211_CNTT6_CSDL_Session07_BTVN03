CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    email VARCHAR(255)
);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    amount DECIMAL(10,2),
    payment_date DATE,
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);

INSERT INTO Students (email) VALUES
('a@gmail.com'),
('b@gmail.com'),
('c@gmail.com');

INSERT INTO Payments (student_id, amount, payment_date) VALUES
(1, 500000, '2024-03-01'),
(2, 700000, '2023-05-01'); -- chỉ student 1 mua năm 2024

-- Query tìm học viên "ngủ đông"
-- Tạo DB + bảng
DROP DATABASE IF EXISTS SchoolDB;
CREATE DATABASE SchoolDB;
USE SchoolDB;

CREATE TABLE Students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(255)
);

CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    amount DECIMAL(10,2),
    payment_date DATE
);

-- Dữ liệu
INSERT INTO Students (email) VALUES
('a@gmail.com'),
('b@gmail.com'),
('c@gmail.com');

INSERT INTO Payments (student_id, amount, payment_date) VALUES
(1, 500000, '2024-03-01'),
(2, 700000, '2023-05-01');

-- Query (KHÔNG dùng YEAR)
SELECT s.email
FROM Students s
WHERE NOT EXISTS (
    SELECT 1
    FROM Payments p
    WHERE p.student_id = s.student_id
      AND p.payment_date >= '2024-01-01'
      AND p.payment_date < '2025-01-01'
);