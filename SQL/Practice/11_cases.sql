/* Case
case is a conditional expression in SQL that works like an if-else or switch statement.
It lets you return different values based on different conditions, all within a single query.
*/

select * from products;

select name, price,
case when (price > 1000) then 'Expensive'
     when (price between 500 and 1000) then 'Moderate'
	 else 'Cheap'
End as price_tag from products;


-- this is just virtual data, but we can also alter it into the real data.

alter table products
add column price_tag text;

select * from products;

update products
set price_tag = 
case when (price > 1000) then 'Expensive'
     when (price between 500 and 1000) then 'Moderate'
	 else 'Cheap'
End;

select * from products;

/* Q1: In the is_available column, you have boolean true and false. 
Show a new column with in_stock and out_of_stock.
*/

select name,
case 
    when is_available then 'in Stock'
	else 'out of Stock'
End as availability_status
from products;

/* Q2: Show product name, stock quantity, and label; high stock if quantity > 100,
medium stock if between 30 and 100, otherwise low stock.
*/

select name, stock_quantity,
case
    when stock_quantity > 100 then 'high stock'
	when stock_quantity between 30 and 100 then 'medium stock'
	else 'low stock'
End as stock_range
from products;