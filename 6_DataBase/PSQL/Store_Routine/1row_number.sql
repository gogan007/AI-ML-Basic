--> 1
SELECT first_name, dept, salary
	FROM employee;

--> 2
SELECT ROW_NUMBER() OVER(),
	first_name, dept, salary
	FROM employee;

--> 3
SELECT ROW_NUMBER() OVER(ORDER BY first_name),
	first_name, dept, salary
	FROM employee;

--> 4
SELECT ROW_NUMBER() OVER(PARTITION BY dept),
	first_name, dept, salary
	FROM employee;