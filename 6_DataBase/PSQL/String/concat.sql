SELECT CONCAT('Hello', 'Sql');

SELECT CONCAT(first_name, last_name) FROM employee;

SELECT CONCAT(first_name, last_name) AS full_name FROM employee;

SELECT id, CONCAT(first_name, last_name), dept AS full_name FROM employee;

SELECT CONCAT(first_name, ' ', last_name) AS full_name FROM employee;

SELECT CONCAT_WS(':', 'Hello', 'Sql', 'Pgadmin');

SELECT CONCAT_WS(' ', first_name, last_name) AS full_name FROM employee;

SELECT CONCAT_WS('  ', first_name, last_name , dept) AS full_name FROM employee;

SELECT id, CONCAT_WS(' ', first_name, last_name) AS full_name, dept FROM employee;
