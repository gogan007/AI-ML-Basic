select * from person;

alter table person
add column age int;

alter table person
drop column age;

alter table person
add column age int default 0;