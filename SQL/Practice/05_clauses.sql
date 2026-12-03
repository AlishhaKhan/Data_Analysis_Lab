/* Clauses
Select - choose which columns to display
From - specify the table
Where - filter rows based on a condition
Group by - group rows for aggregation
Having - filter aggregated groups (used after group by)
Order by - sort the result in ascending or descending order
Limit - limit the number of rows returned
As - rename columns or tables temporarily (aliasing)
Distinct - return unique/distinct values
*/

Select * from products
 
/*Q1: Show the name and price of all products.*/
Select name, price from products;

/*Q2: Show all products where the category is 'Electronics'.*/
Select * from products where category = 'Electronics';

/*Q3: Group products by category. Show each category once.*/
Select category from products;
Select category from products Group By category;

/*Q4: Show categories that have more than 1 product. (Use after Group By).*/
Select category, count(*) from products
Group By category
Having count(*) > 1;

/*Q5: Show all products sorted by price in ascending order. */
Select * from products order by price;
Select * from products order by price DESC;

/*Q6: Show only the first 3 products from the table.*/
Select * from products limit 3;

/*Q7: Show product name as "Item_Name" and price as "Item_Price".*/
Select name as Item_Name, price as Item_Price from products;

/*Q8: Show all the unique categories from the products.*/
Select Distinct category from products;