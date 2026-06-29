SELECT * FROM employee;

CREATE OR REPLACE PROCEDURE update_emp_salary(
p_employee_id INT,
p_new_salary NUMERIC
)
LANGUAGE plpgsql
AS $$
BEGIN
UPDATE employee
SET salary = p_new_salary
WHERE id = p_employee_id;
END;
$$;

CALL update_emp_salary(10,51000);