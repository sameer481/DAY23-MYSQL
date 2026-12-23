-- ============================================================
-- Day 23 - MySQL Set Operators (Theory & Queries)
-- ============================================================

-- 1. Setup Sample Database & Tables
CREATE DATABASE IF NOT EXISTS day23_set_operators;
USE day23_set_operators;

DROP TABLE IF EXISTS employees_ny;
DROP TABLE IF EXISTS employees_sf;

CREATE TABLE employees_ny (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);

CREATE TABLE employees_sf (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);

-- 2. Insert Sample Data
INSERT INTO employees_ny (emp_id, emp_name, department, salary) VALUES
(1, 'Alice', 'Engineering', 90000),
(2, 'Bob', 'Marketing', 70000),
(3, 'Charlie', 'Engineering', 85000),
(4, 'Diana', 'HR', 65000);

INSERT INTO employees_sf (emp_id, emp_name, department, salary) VALUES
(3, 'Charlie', 'Engineering', 85000), -- Duplicate across both offices
(4, 'Diana', 'HR', 65000),            -- Duplicate across both offices
(5, 'Eve', 'Finance', 78000),
(6, 'Frank', 'Engineering', 95000);

-- ============================================================
-- 3. UNION (Combines results & removes duplicates)
-- ============================================================
SELECT emp_id, emp_name, department, salary FROM employees_ny
UNION
SELECT emp_id, emp_name, department, salary FROM employees_sf;

-- ============================================================
-- 4. UNION ALL (Combines results & keeps duplicates)
-- ============================================================
SELECT emp_id, emp_name, department, salary FROM employees_ny
UNION ALL
SELECT emp_id, emp_name, department, salary FROM employees_sf;

-- ============================================================
-- 5. UNION with ORDER BY and LIMIT
-- ============================================================
SELECT emp_id, emp_name, department, salary FROM employees_ny
UNION
SELECT emp_id, emp_name, department, salary FROM employees_sf
ORDER BY salary DESC
LIMIT 4;

-- ============================================================
-- 6. INTERSECT (MySQL 8.0.31+)
--    Returns rows present in BOTH tables
-- ============================================================
SELECT emp_id, emp_name, department, salary FROM employees_ny
INTERSECT
SELECT emp_id, emp_name, department, salary FROM employees_sf;

-- Alternative for MySQL < 8.0.31 using INNER JOIN:
SELECT ny.emp_id, ny.emp_name, ny.department, ny.salary
FROM employees_ny ny
INNER JOIN employees_sf sf
    ON ny.emp_id = sf.emp_id;

-- ============================================================
-- 7. EXCEPT (MySQL 8.0.31+)
--    Returns rows in employees_ny that are NOT in employees_sf
-- ============================================================
SELECT emp_id, emp_name, department, salary FROM employees_ny
EXCEPT
SELECT emp_id, emp_name, department, salary FROM employees_sf;

-- Alternative for MySQL < 8.0.31 using LEFT JOIN:
SELECT ny.emp_id, ny.emp_name, ny.department, ny.salary
FROM employees_ny ny
LEFT JOIN employees_sf sf
    ON ny.emp_id = sf.emp_id
WHERE sf.emp_id IS NULL;
