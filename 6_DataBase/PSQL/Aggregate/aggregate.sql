SELECT COUNT(id) FROM employee;

SELECT SUM(salary) FROM employee;

SELECT AVG(salary) FROM employee;

SELECT MAX(salary) FROM employee;

SELECT MIN(salary) FROM employee;

SELECT id, first_name, salary FROM employee
WHERE 
salary = (SELECT MAX(salary) FROM employee);
