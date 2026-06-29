--> 1
select dept, avg(salary) from employee
	group by dept;

--> 2
WITH avg_sal AS (
SELECT dept, AVG(salary) AS avg_salary FROM employee
	GROUP BY dept)

--> 3
WITH avg_sal AS (
SELECT dept, AVG(salary) AS avg_salary FROM employee
	GROUP BY dept)

SELECT  e.id,
		e.first_name,
		e.dept,
		e.salary,
		a.avg_salary
	
	FROM employee e
	JOIN avg_sal a ON e.dept = a.dept;

--> 4
WITH avg_sal AS (
SELECT dept, AVG(salary) AS avg_salary FROM employee
	GROUP BY dept)

SELECT  e.id,
		e.first_name,
		e.dept,
		e.salary,
		a.avg_salary
	
	FROM employee e
	JOIN avg_sal a ON e.dept = a.dept
	WHERE e.salary > a.avg_salary;
 -- WHERE e.salary >= a.avg_salary;


--> 5
WITH max_sal AS (
SELECT dept, MAX(salary) AS max_salary FROM employee
	GROUP BY dept)

SELECT  e.id,
		e.first_name,
		e.dept,
		e.salary
	
	FROM employee e
	JOIN max_sal m ON e.dept = m.dept
	WHERE e.salary = m.max_salary;