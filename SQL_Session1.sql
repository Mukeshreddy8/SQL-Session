-- SQL MASTER PRACTICE FILE

CREATE DATABASE company_db;

USE company_db;

CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    salary DECIMAL(10,2),
    joining_date DATE
);

INSERT INTO employees VALUES
(1, 'Raj', 25, 50000, '2023-01-10'),
(2, 'Amit', 30, 70000, '2022-05-15'),
(3, 'Neha', 28, 65000, '2021-03-20'),
(4, 'John', NULL, 40000, '2020-07-01');

-- Comments
SELECT * FROM employees;

-- Operators
SELECT * FROM employees WHERE salary > 60000;
SELECT * FROM employees WHERE salary BETWEEN 40000 AND 70000;
SELECT * FROM employees WHERE salary > 50000 AND age < 30;

-- NULL Values
SELECT * FROM employees WHERE age IS NULL;

-- Aliases
SELECT name AS employee_name, salary AS income FROM employees;

-- SELECT
SELECT * FROM employees;
SELECT name, salary FROM employees;

-- DISTINCT
SELECT DISTINCT age FROM employees;

-- WHERE
SELECT * FROM employees WHERE salary > 50000;

-- STRING FUNCTIONS

SELECT UPPER(name) AS upper_name FROM employees;

SELECT LOWER(name) AS lower_name FROM employees;

SELECT name, LENGTH(name) AS name_length FROM employees;

SELECT CONCAT(name, ' - Employee') AS full_text FROM employees;

SELECT SUBSTRING(name, 1, 3) AS short_name FROM employees;

SELECT REPLACE(name, 'a', '@') AS replaced_name FROM employees;

SELECT TRIM('   Hello   ') AS trimmed_text;

SELECT LEFT(name, 2) AS left_part FROM employees;

SELECT RIGHT(name, 2) AS right_part FROM employees;

SELECT INSTR(name, 'a') AS position_of_a FROM employees;

-- NUMERIC FUNCTIONS

SELECT ROUND(salary, 2) AS rounded_salary FROM employees;

SELECT CEIL(salary) AS ceil_salary FROM employees;

SELECT FLOOR(salary) AS floor_salary FROM employees;

SELECT ABS(-salary) AS absolute_salary FROM employees;

SELECT POWER(2, 3) AS power_value;

SELECT SQRT(16) AS square_root;

SELECT MOD(salary, 2) AS remainder FROM employees;

SELECT RAND() AS random_number;

SELECT GREATEST(50000, 70000, 60000) AS max_value;

SELECT LEAST(50000, 70000, 60000) AS min_value;

-- DATE FUNCTIONS

SELECT NOW() AS current_datetime;

SELECT CURDATE() AS current_date;

SELECT CURTIME() AS current_time;

SELECT DATE_ADD(joining_date, INTERVAL 5 DAY) AS new_date FROM employees;

SELECT DATE_SUB(joining_date, INTERVAL 2 MONTH) AS new_date FROM employees;

SELECT DATEDIFF(NOW(), joining_date) AS days_difference FROM employees;

SELECT YEAR(joining_date) AS year FROM employees;

SELECT MONTH(joining_date) AS month FROM employees;

SELECT DAY(joining_date) AS day FROM employees;

SELECT DAYNAME(joining_date) AS day_name FROM employees;

SELECT MONTHNAME(joining_date) AS month_name FROM employees;

SELECT EXTRACT(YEAR FROM joining_date) AS extracted_year FROM employees;

SELECT LAST_DAY(joining_date) AS last_day FROM employees;

-- CAST / CONVERT

SELECT CAST('100' AS SIGNED) AS string_to_int;

SELECT CAST(500 AS CHAR) AS int_to_string;

SELECT CONVERT('2025-01-01', DATE) AS converted_date;
