SELECT SUBSTRING('Karmur Gogan', 1, 6);

SELECT SUBSTRING('Karmur Goga Gogann', 8, 5);


SELECT LEFT('Karmur Gogan', 6);

SELECT RIGHT('Karmur Gogan', 5);


SELECT REPLACE('Gogan Karmur', 'Karmur', 'Ahir');

SELECT *, REPLACE(dept, 'IT', 'TECH') FROM employee;


SELECT REVERSE('Gogan');

SELECT REVERSE(first_name) FROM employee;


SELECT SUBSTR('Karmur Gogan', 8,4);


SELECT LENGTH('  Karmur Gogan  ');

SELECT LENGTH(TRIM('  Karmur Gogan  '));


SELECT POSITION('Go' IN 'Karmur Gogan');

