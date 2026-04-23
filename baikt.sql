CREATE DATABASE IF NOT EXISTS CompanyDB;
USE CompanyDB;
-- Bảng Department 
CREATE TABLE Department (
    dept_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);
-- Bảng Employee
CREATE TABLE Employee (
    emp_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    emp_name VARCHAR(100) NOT NULL,
    gender INT DEFAULT 1,
    birth_date DATE,
    salary DECIMAL,
    dept_id INT NOT NULL,
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id) ON UPDATE CASCADE
);

-- Bảng project
CREATE TABLE Project (
    project_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    project_name VARCHAR(150) NOT NULL,
    emp_id INT,
    start_date DATE DEFAULT (CURRENT_DATE()),
    end_date DATE,
    FOREIGN KEY (emp_id) REFERENCES Employee(emp_id)
);
-- Thêm cột email vào bảng Employee.
ALTER TABLE Employee
ADD COLUMN email VARCHAR(100) UNIQUE;

-- Thay đổi cột project_name trong bảng Project
ALTER TABLE Project
MODIFY COLUMN project_name VARCHAR(200) NOT NULL;

-- Thêm ràng buộc: 
ALTER TABLE Project
ADD CONSTRAINT chk_project_date_order CHECK (end_date >= start_date);

-- Thêm dữ liệu vào bảng Department
INSERT INTO Department (dept_id, dept_name, location) VALUES
(1, 'IT', 'Ha Noi'),
(2, 'HR', 'HCM'),
(3, 'Marketing', 'Da Nang');

-- Thêm dữ liệu vào bảng Employee
INSERT INTO Employee (emp_id, emp_name, gender, birth_date, salary, dept_id, email) VALUES
(1, 'Nguyen Van A', 1, '1990-01-15', 1500, 1, 'a@gmail.com'),
(2, 'Tran Thi B', 0, '1995-05-20', 1200, 1, 'b@gmail.com'),
(3, 'Le Minh C', 1, '1988-10-10', 2000, 2, 'c@gmail.com'),
(4, 'Pham Thi D', 0, '1992-12-05', 1800, 3, 'd@gmail.com');

-- Thêm dữ liệu vào bảng Project
INSERT INTO Project (project_id, project_name, emp_id, start_date, end_date) VALUES
(101, 'Website Redesign', 1, '2024-01-01', '2024-06-01'),
(102, 'Recruitment System', 3, '2024-02-01', '2024-08-01'),
(103, 'Marketing Campaign', 4, '2024-03-01', NULL);



