/*
Topic: PostgreSQL CRUD Operations (Create, Read, Update, Delete)
Author: Alisha Khan
Date: Nov 26, 2026
*/

-- 1. CREATE: Creating the students table with constraints
Create Table students(
student_id INT,
name char(50),
age INT,
grade char(1)
);

-- 2. INSERT: Adding sample records into the table
Insert into students(student_id, name, age, grade)
Values (1, 'Ayra', 5, 'A'),
       (2, 'Salar', 6, 'B'),
	   (3, 'Shawaiz', 3, 'A');

-- 3. READ: Fetching records using WHERE filter
Select * from students;	   

Select name from students;

Select name from students where age = 6;

-- 4. UPDATE: Modifying an existing record
Update students
set age = 7
where name = 'Salar';

select * from students;

-- 5. DELETE: Removing a specific record
Delete from students
where name = 'Shawaiz';

select * from students;