SELECT * FROM employee
WHERE dept in ('IT','Finance');

SELECT * FROM employee
WHERE dept not in ('IT','Finance');

SELECT * FROM employee
WHERE salary between 50000 and 70000;

-- SELECT * FROM employee
-- WHERE salary >= 50000 and salary <= 70000;