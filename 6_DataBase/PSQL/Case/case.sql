select * from employee;

SELECT id, first_name, salary,
CASE 
    WHEN salary >= 50000 THEN 'High'
    ELSE 'Low'
END AS salary_category
FROM employee;



SELECT id, first_name, salary,
CASE 
    WHEN salary >= 60000 THEN 'High'
	WHEN salary >= 50000
	 AND salary < 60000 THEN 'Medium'
    ELSE 'Low'
END AS salary_category
FROM employee;


SELECT id, first_name, salary,
CASE 
    WHEN salary >= 60000 THEN 'High'
	WHEN salary BETWEEN 50000 AND 60000 THEN 'Medium'
    ELSE 'Low'
END AS salary_category
FROM employee;