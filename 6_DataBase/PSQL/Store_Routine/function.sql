CREATE OR REPLACE FUNCTION dept_max_sal_emp_info(dept_name VARCHAR)
RETURNS TABLE(id INT, first_name VARCHAR, salary INT) 
AS $$
BEGIN
    RETURN QUERY
    SELECT 
        e.id,  e.first_name, e.salary
    FROM 
        employee e
    WHERE 
        e.dept = dept_name
        AND e.salary = (
            SELECT MAX(emp.salary)
            FROM employee emp
            WHERE emp.dept = dept_name
        );
	END;
	$$ LANGUAGE plpgsql;

SELECT * FROM dept_max_sal_emp_info('IT');
