alter table person
add column 
	mobile varchar(100) unique check (length (mobile) >= 10);

alter table person
alter column mobile
set default '9999999999';

insert into person(mobile)
values (8200546684);

alter table person
drop constraint person_mobile_check;

insert into person(mobile)
values (8200);

DELETE FROM person 
WHERE mobile = '8200';

alter table person
add constraint mobile_number_less_then_10 check (length (mobile) >= 10);