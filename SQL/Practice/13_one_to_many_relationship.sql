--one-to-many relationship

--here we create 2 tables
create table students(
student_id serial primary key,
name varchar(100)
);

create table marks(
mark_id serial primary key,
student_id int,
subject varchar(100),
marks int,
foreign key (student_id) references students (student_id)
);

--now insert some data
insert into students(name)
values('Salar'), ('Ayra'), ('Shawaiz');

insert into marks(student_id, subject, marks)
values
(1, 'English', 85),
(1, 'Math', 89),
(1, 'Science', 92),

(2, 'English', 80),
(2, 'Math', 75),
(2, 'Science', 78),

(3, 'English', 72),
(3, 'Math', 70),
(3, 'Science', 74);

select * from students;
select * from marks;

-- after joining both tables
select * from students s join marks m on s.student_id = m.student_id;

-- Q1: Show each student's name along with their subject and marks.

select s.name, m.subject, m.marks from students s join marks m on s.student_id = m.student_id;

-- Q2: Show marks for only 'Salar' in all subjects.

select s.name, m.subject, m.marks 
from students s join marks m 
on s.student_id = m.student_id
where name = 'Salar';

-- Q3: Show only those subjects where marks are above 80.
select s.name, m.subject, m.marks 
from students s join marks m 
on s.student_id = m.student_id
where m.marks > 80;

-- Q4: Sort all students' subject marks in descending order of marks.
select s.name, m.subject, m.marks 
from students s join marks m 
on s.student_id = m.student_id
ORDER BY m.marks DESC;

-- Q5: Show each student's average marks.
SELECT s.name, ROUND(AVG(m.marks), 2) AS average_marks
FROM students s 
JOIN marks m 
  ON s.student_id = m.student_id
GROUP BY s.student_id, s.name;