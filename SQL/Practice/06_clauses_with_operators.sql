/* Clauses with operators
Now if you know a language,
you might know about operators.
Some of the basic operators are:
Comparison (=, !=, <, >, <=, >=)
Range(between)
Set(in)
Pattern(like)
Logical(and, or, not)
Null or Not Null
*/ 

Select * from products;

--Comparison Operators
select * from products where category = 'Electronics'
select * from products where category != 'Electronics'
select * from products where price > 1000;
select * from products where price < 1000;
select * from products where price < 1000 and category = 'Electronics';
select * from products where price < 1000 and price > 400;

--Between & Range
select * from products where price Between 400 and 1000;

--Set(in)
select * from products where category = 'Electronics' or category = 'Fitness' or category = 'Home & Kitchen'
select * from products where category in ('Electronics', 'Home & Kitchen', 'Stationary');

--Pattern(like)
select * from products where sku_code like 'W%';
select * from products where sku_code like '%123%';
select * from products where sku_code like '_B%';

--Is true Or Not
select * from products where category = 'Electronics';
select * from products where not category = 'Electronics';