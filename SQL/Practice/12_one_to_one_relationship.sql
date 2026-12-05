/* Relationships
In a relational database, data is stored across multiple tables, 
and these tables are connected through relationships.
*/

/* Types of relationships
one to one (1:1)
one to many (1:N) - 🔥 most common
many to many (M:N)
*/

-- one to one relationship
-- create 2 tables

create table students(
student_id serial primary key,
name varchar(100) not null
);

insert into students(name)
values
('Salar Khan'),
('Ayra Khan'),
('Shawaiz Khan');

select * from students;

create table student_profile(
student_id int primary key,
address text,
age int,
phone varchar(15)
);

insert into student_profile(student_id, address, age, phone)
values
(1, 'Karachi, Pakistan', 8, '99999999999'),
(2, 'Karachi, Pakistan', 6, '88888888888'),
(3, 'Karachi, Pakistan', 4, '77777777777'); 

alter table student_profile
add constraint fk_student_id
foreign key (student_id)
references students(student_id);

select * from student_profile;

select
s.student_id,
s.name,
sp.address,
sp.age,
sp.phone
from students s
join student_profile sp
on s.student_id = sp.student_id;