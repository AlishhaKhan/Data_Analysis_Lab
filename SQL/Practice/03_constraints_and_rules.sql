/*
====================================================================
Topic: Constraints & Table Rules
Purpose: Enforce data integrity and prevent invalid data entry.
====================================================================
- PRIMARY KEY: Uniquely identifies each row (UNIQUE + NOT NULL).
- NOT NULL    : Ensures a column cannot have empty (NULL) values.
- UNIQUE      : Prevents duplicate values across all rows in a column.
- DEFAULT     : Assigns a fallback value if no input is provided.
- CHECK       : Validates that values meet a specific condition.
- FOREIGN KEY: Links two tables and enforces referential integrity.
====================================================================
*/

Create table random(
ID serial Primary key,
name varchar(100) not null,
email text unique not null,
created_at date default now(),
age int check (age >= 18)
);

Insert into random (name, email, age)
values ('Alisha', 'alisha@gmail.com', 25);

Select * from random