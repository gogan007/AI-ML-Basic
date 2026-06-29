SELECT dept FROM employee GROUP BY dept;

SELECT dept, COUNT(id) FROM employee GROUP BY dept;

SELECT dept, SUM(salary) FROM employee GROUP BY dept;