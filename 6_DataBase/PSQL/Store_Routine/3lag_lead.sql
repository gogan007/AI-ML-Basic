--> 1
SELECT first_name, salary,
	LAG(salary) OVER()
	FROM employee;

--> 2
SELECT first_name, salary,
	LAG(salary) OVER(ORDER BY salary DESC)
	FROM employee;

--> 3
SELECT first_name, salary,
	LEAD(salary) OVER(ORDER BY salary DESC)
	FROM employee;

--> 4
SELECT first_name, salary,
	LEAD(salary) OVER(ORDER BY salary DESC),
	(salary - LEAD(salary) OVER(ORDER BY salary DESC)) AS sal_diff
	FROM employee;