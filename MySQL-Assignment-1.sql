CREATE DATABASE employee;
USE employee;
CREATE TABLE Departments 
(department_id INT,
    department_name VARCHAR(100));
    CREATE TABLE Location 
    (location_id INT,
    location VARCHAR(30));
    CREATE TABLE Employees 
    (employee_id INT,
    employee_name VARCHAR(50),
    gender ENUM('M','F'),
    age INT,
    hire_date DATE,
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2));
    show tables;
ALTER TABLE Employees
ADD email VARCHAR(255);
SELECT * FROM Employees;
ALTER TABLE Employees
MODIFY designation VARCHAR(200);
ALTER TABLE Employees
DROP COLUMN age;
ALTER TABLE Employees
RENAME COLUMN hire_date TO date_of_joining;
DESCRIBE Employees;
RENAME TABLE Departments TO Departments_Info;
RENAME TABLE Location TO Locations;
SHOW TABLES;
TRUNCATE TABLE Employees;
DROP TABLE Employees;
DROP DATABASE employee;
DROP DATABASE IF EXISTS employee;
CREATE DATABASE employee;
USE employee;
SELECT DATABASE();
CREATE TABLE Departments 
(department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE);
    DESCRIBE Departments;
    CREATE TABLE Location 
    (location_id INT AUTO_INCREMENT PRIMARY KEY,
    location VARCHAR(30) NOT NULL UNIQUE);
    DESCRIBE Location;
    SHOW TABLES;
    INSERT INTO Departments
VALUES (1, 'HR');
INSERT INTO Departments
VALUES (2, 'Finance');
SELECT * FROM Departments;
    CREATE TABLE Employees 
    (employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL,
    gender ENUM('M','F'),
    age INT CHECK (age >= 18),
    hire_date DATE DEFAULT (CURRENT_DATE),
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2),FOREIGN KEY (department_id)
        REFERENCES Departments(department_id),FOREIGN KEY (location_id)
        REFERENCES Location(location_id));
        SHOW TABLES;
        SELECT * FROM Employees;
        DESCRIBE Departments;
DESCRIBE Location;
DESCRIBE Employees;