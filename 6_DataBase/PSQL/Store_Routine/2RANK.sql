--> 1
SELECT first_name, salary,
	RANK() OVER()
	FROM employee;

--> 2
SELECT first_name, salary,
	RANK() OVER(ORDER BY salary)
	FROM employee;

CALL update_emp_salary(9,60000);

--> 3
SELECT first_name, salary,
	RANK() OVER(ORDER BY salary DESC)
	FROM employee;

--> 4
SELECT first_name, salary,
	DENSE_RANK() OVER(ORDER BY salary DESC)
	FROM employee;