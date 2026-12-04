/* Alter
It is used to modify the structure of an existing table without deleting its data.
*/

create table students(
student_id serial primary key,
name varchar(100),
age bigint
);

select * from students;

insert into students(name, age)
values ('salar', 7),
        ('ayra', 5);

--1. add column
alter table students
add column email varchar(100) default 'not provided';
select * from students;

--2. drop column
alter table students
drop column email;
select * from students;

--3. rename column
alter table students
rename column name to full_name;
select * from students;

--4. change data type of column
alter table students
alter column age type smallint;
select * from students;

--5. set a default value
alter table students
alter column age set default 4;
select * from students;

--6. remove a default value
alter table students
alter column age drop default;
select * from students;

--7. add constraints
alter table students
add constraint age_check check (age >= 0);
select * from students;

--8. drop a constraint
alter table students
drop constraint age_check;
select * from students;

--9. rename table
alter table students
rename to school_students;
select * from school_students;