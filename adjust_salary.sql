
CREATE TABLE employees
(
    emp_id SERIAL PRIMARY KEY,
    emp_name VARCHAR(100),
    job_level INT,
    salary NUMERIC
);

-- DỮ LIỆU MẪU


INSERT INTO employees(emp_name, job_level, salary)
VALUES
    ('Nguyen Van A', 1, 1000),
    ('Tran Thi B', 2, 2000),
    ('Le Van C', 3, 3000);

CREATE OR REPLACE PROCEDURE adjust_salary(
    IN p_emp_id INT,
    INOUT p_new_salary NUMERIC
)
LANGUAGE plpgsql
AS
$$
DECLARE
v_job_level INT;
BEGIN

-- Lấy bậc công việc
SELECT job_level
INTO v_job_level
FROM employees
WHERE emp_id = p_emp_id;

-- Kiểm tra nhân viên tồn tại
IF v_job_level IS NULL THEN
        RAISE EXCEPTION 'Nhan vien khong ton tai';
END IF;

-- Level 1 tăng 5%
    IF v_job_level = 1 THEN

UPDATE employees
SET salary = salary * 1.05
WHERE emp_id = p_emp_id;

-- Level 2 tăng 10%
ELSIF v_job_level = 2 THEN

UPDATE employees
SET salary = salary * 1.10
WHERE emp_id = p_emp_id;

-- Level 3 tăng 15%
ELSIF v_job_level = 3 THEN

UPDATE employees
SET salary = salary * 1.15
WHERE emp_id = p_emp_id;

END IF;

-- Trả về lương mới
SELECT salary
INTO p_new_salary
FROM employees
WHERE emp_id = p_emp_id;

END;
$$;
-- KIỂM TRA DỮ LIỆU BAN ĐẦU


SELECT
    emp_id,
    emp_name,
    job_level,
    salary
FROM employees;

-- TEST PROCEDURE

CALL adjust_salary(3, NULL);

-- Kiểm tra kết quả
SELECT
    emp_id,
    emp_name,
    job_level,
    salary
FROM employees;