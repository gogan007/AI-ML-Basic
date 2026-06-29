-- Create the Trigger Function
CREATE OR REPLACE FUNCTION check_salary()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.salary < 0 THEN
        NEW.salary = 0;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;


-- Create the Trigger
CREATE TRIGGER before_insert_or_update_salary
BEFORE INSERT OR UPDATE ON employee
FOR EACH ROW
EXECUTE FUNCTION check_salary();

CALL update_emp_salary(8,-7777);

CALL add_employee('Ridham', 'Dodiya', 'ridhamdodiya@gmail.com', 'HR',-71800, '2020-07-07');

SELECT * FROM employee;