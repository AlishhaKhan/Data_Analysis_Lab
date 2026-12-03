-- Test 2

select * from products;

--Q1: Display the name and price of the cheapest product in the entire table.
select name, price from products
where price = (select min(price) from products);

--Q2: Find the average price of products that belong to the 'Home & Kitchen' 
--or 'Fitness' category.
select round(avg(price),2) from products 
where category in ('Home & Kitchen', 'Fitness');

--Q3: Show product names and stock quantity where the product is available, 
--stock is more than 50, and price is not equal to 299.
select name, stock_quantity from products
where is_available = True and stock_quantity > 50 and price != 299.00;

--Q4: Find the most expensive product in each category (name and price).
select category, Max(price) as Max_price from products
group by category;

--Q5: show all unique categories in uppercase, sorted in descending order.
select Distinct Upper(category) as category_upper
from products
order by category_upper DESC;