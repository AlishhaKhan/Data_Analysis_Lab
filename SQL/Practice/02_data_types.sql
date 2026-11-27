/* If we talk about SQL, we have multiple data types; these include.
1) Numeric Data Types
2) Character/String Data Types
3) Boolean Type
4) Date and Time Types */

-- 1) Numeric Data Type
create table numbers (
Id serial,
age smallint,
price numeric(4,2),
rating Real
);

Insert into numbers(age, price, rating)
values(24, 23.67, 12.567)

Select * from numbers

--2) Char/String Data Type
create table strings(
code char(5),
email varchar(100),
bio text
);

Insert into strings
values('23vb4', 'alisha@gmail.com', 'hello, I am a data scientist and I am also good with AI.');

Select * from strings

-- 3) Boolean Data Type
CREATE TABLE task_tracker (
    task_id SERIAL PRIMARY KEY,
    task_name VARCHAR(50),
    is_completed BOOLEAN,
    is_urgent BOOLEAN DEFAULT FALSE
); 

Insert into task_tracker (task_name, is_completed, is_urgent)
Values 
    ('PostgreSQL CRUD Practice', TRUE, FALSE),
    ('Power BI Dashboard Setup', FALSE, TRUE),
    ('GitHub Portfolio Update', TRUE, TRUE);

Select * from task_tracker;
Select * From task_tracker where is_completed = TRUE;

-- 4) Date and Time Type
Create table study_logs (
    log_id SERIAL PRIMARY KEY,
    topic_name VARCHAR(50),
    study_date DATE,
    start_time TIME,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

Insert into study_logs (topic_name, study_date, start_time)
Values 
    ('PostgreSQL CRUD Operations', '2026-11-26', '21:15:00'),
    ('PostgreSQL Data Types', '2026-11-27', '19:00:00');

Select * from study_logs;