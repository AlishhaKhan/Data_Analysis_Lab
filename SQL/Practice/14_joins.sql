/* Joins
joins are used to combine rows from two or more tables based on a related column, 
usually a primary key in one table and a foreign key in another. 
*/

/* Types
inner join - returns only matching rows
left join - return all rows from the left table
right join - return all rows from the right table
full join - returns all rows from both tables
cross join - returns the Cartesian product (every combination)
*/

create table customers_join (
    cust_id INT PRIMARY KEY,
    cust_name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE orders_join (
    order_id INT PRIMARY KEY,
    cust_id INT,
    product VARCHAR(50),
    amount INT
);

INSERT INTO customers_join VALUES
(1, 'Hira', 'Karachi'),
(2, 'Sara', 'Lahore'),
(3, 'Zain', 'Islamabad'),
(4, 'Bilal', 'Karachi');

INSERT INTO orders_join VALUES
(101, 1, 'Laptop', 120000),
(102, 2, 'Mouse', 2500),
(103, 1, 'Keyboard', 4500),
(104, NULL, 'Monitor', 35000);

--INNER JOIN (Sirf matching rows — Zain, Bilal, aur Order 104 nahi aayenge):
SELECT c.cust_name, c.city, o.product, o.amount
FROM customers_join c
INNER JOIN orders_join o ON c.cust_id = o.cust_id

--LEFT JOIN (Left table customers_join ke saare log — Zain aur Bilal ke samne NULL aayega):
SELECT c.cust_name, o.product, o.amount
FROM customers_join c
LEFT JOIN orders_join o ON c.cust_id = o.cust_id;

--RIGHT JOIN (Right table orders_join ke saare orders — Order 104 Monitor aayega, cust_name NULL hoga):
SELECT c.cust_name, o.order_id, o.product, o.amount
FROM customers_join c
RIGHT JOIN orders_join o ON c.cust_id = o.cust_id;

--FULL JOIN (Dono tables ka sab kuch — matching + non-matching dono):
SELECT c.cust_name, o.order_id, o.product, o.amount
FROM customers_join c
FULL JOIN orders_join o ON c.cust_id = o.cust_id;

--CROSS JOIN (Har customer × har order = 4 x 4 = 16 combinations — is mein ON nahi lagta):
SELECT c.cust_name, o.product
FROM customers_join c
CROSS JOIN orders_join o;