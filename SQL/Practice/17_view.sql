/* Views
A view is a virtual table based on a SQL query.
It doesn't store actual data; it shows results when accessed, like a saved query.

Why we use;
simplify complex queries - save a long query and access it like a table
reuse logic - no need to rewrite joins or filters again and again
security - expose only selected columns
abstraction - hide table complexity for fronend/dashboard users
maintainability - if logic changes, updating the view changes reflects everywhere

*/

select * from products;

--1. Get only available fitness items regularly.
create view fitness_item as
select product_id, name, price, stock_quantity
from products
where category = 'Fitness';
select * from fitness_item;

--2. View for low stock items.
create view low_stock as
select name, category, stock_quantity
from products
where stock_quantity < 30;
select * from low_stock;

