select * from person;

alter table person
rename column name to first_name;

alter table person
rename to persons;

-- alter table persons
-- rename table persons to person;

alter table persons
rename to person;

alter table person
alter column first_name
set data type varchar(50);

alter table person
alter column first_name
set default 'Unknown';

alter table person
alter column first_name
drop default;

alter table person
alter column first_name
set not null;

alter table person
alter column first_name
drop not null;