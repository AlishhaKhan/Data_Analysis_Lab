/* Many-to-Many Relationship
*/

create table students(
student_id int primary key,
student_name varchar(100)
);

insert into students(student_id, student_name)
values
(1,'Areej'), (2,'Shaveer'), (3,'Salar');

select * from students;

create table courses(
course_id int primary key,
course_name varchar(100)
);

insert into courses(course_id, course_name)
values
(101,'Excel'), (102,'SQL'), (103,'Power BI');

select * from courses;

create table student_courses(
student_id int,
course_id int,
primary key (student_id, course_id),
foreign key(student_id) references students(student_id),
foreign key (course_id) references courses(course_id)
);


insert into student_courses(student_id, course_id) 
values
(1, 101), -- Areej -> Excel
(1, 102), -- Areej -> SQL
(2, 101), -- Shaveer -> Excel
(2, 103), -- Shaveer -> Power BI
(3, 102); -- Salar -> SQL

--Q1: Show the list of students with the courses they are enrolled in.
select 
s.student_name,
c.course_name
from student_courses sc
join students s 
on sc.student_id =s.student_id
join courses c on sc.course_id = c.course_id;

--Q2: Find all the courses taken by the student named 'Areej'.
select 
c.course_name
from
student_courses sc
join students s
on sc.student_id = s.student_id
join courses c
on sc.course_id = c.course_id
where
s.student_name = 'Areej';