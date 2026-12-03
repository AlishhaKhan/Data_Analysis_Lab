/* Aggregation Functions
Count() - count number of rows - total num of products
Sum() - add numeric values - total stock in a category
Avg() - calculate avg - avg price of accessories
Min() - find smallest value - cheapest product
Max() - find highest value - most expensive product
*/

select * from products;

--total num of products
select count(product_id) from products;

--total stock in a category
select price from products;
select sum(price) from products;
select sum(price) from products where category = 'Electronics' or category = 'Stationary';

--avg price of accessories
select avg(price) from products;
select round(avg(price),2) from products;

--cheapest product
select min(price) from products;

--most expensive product
select max(price) from products;