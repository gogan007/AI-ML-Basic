SELECT * FROM employee;

CREATE OR REPLACE PROCEDURE add_employee(
p_fname VARCHAR,
p_lname VARCHAR,
p_email VARCHAR,
p_dept VARCHAR,
p_salary NUMERIC,
p_hire_date DATE
)
LANGUAGE plpgsql
AS $$
BEGIN
INSERT INTO employee (first_name, last_name, email, dept, salary, hire_date)
VALUES (p_fname, p_lname, p_email, p_dept, p_salary, p_hire_date);
END;
$$;


CALL add_employee('Gogan', 'Karmur', 'gogankarmur@gmail.com', 'IT', 77000, '2026-07-17');


-- 1. Find the name of your sequence and restart it at 11
ALTER SEQUENCE employee_id_seq RESTART WITH 11;

DELETE FROM employee 
WHERE id = 13;