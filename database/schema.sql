CREATE DATABASE IF NOT EXISTS web_assignment;
USE web_assignment;

CREATE TABLE IF NOT EXISTS student_exam (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    age INT NOT NULL,
    exam_date DATE NOT NULL
);
