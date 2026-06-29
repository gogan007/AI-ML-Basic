select concat_ws(' : ',id,first_name,last_name,dept) 
as detail from employee;

select concat_ws(' : ',id,first_name,last_name,dept) from employee
where id = 1;

select concat_ws(' : ',id,concat_ws(' ', first_name,last_name),dept, salary) from employee
where id = 1;

select concat_ws(':', id, first_name,upper(dept)) from employee
where id = 4;


select id, first_name from employee;

select concat('D',id), first_name from employee;

select concat(dept,id), first_name from employee;

select concat(left(dept,1), id), first_name from employee;

