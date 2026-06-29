--> 1
SELECT SUM(salary) FROM employee;

--> 2
SELECT SUM(salary) OVER()
	FROM employee;

--> 3
SELECT first_name, salary,
	SUM(salary) OVER()
	FROM employee;

--> 4
SELECT first_name, salary,
	SUM(salary) OVER(ORDER BY salary)
	FROM employee;

--> 5
SELECT first_name, salary,
	AVG(salary) OVER(ORDER BY salary)
	FROM employee;