select first_name, salary,
case 
	when salary > 0 then salary * 0.10
	end as bouns
from employee;


select first_name, salary,
case 
	when salary > 0 then round(salary * 0.10)
	end as bouns
from employee;


SELECT
CASE 
    WHEN salary >= 60000 THEN 'High'
	WHEN salary BETWEEN 50000 AND 60000 THEN 'Medium'
    ELSE 'Low'
END AS salary_category, COUNT(id)
FROM employee
GROUP BY salary_category;