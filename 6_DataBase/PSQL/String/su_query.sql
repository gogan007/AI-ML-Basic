select * from employee
where salary = (select max(salary) from employee);

select * from employee
where salary = (select min(salary) from employee);