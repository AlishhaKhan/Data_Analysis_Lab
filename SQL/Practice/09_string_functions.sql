/* String Functions 
These are used to manipulate text data, like names, categories, SKUs, etc.
They can help you;
clean text
extract parts of a string
convert cases
replace or remove characters
*/

/* The first set of functions are upper, lower and length functions.
select upper(name) from products;
*/

select * from products;

select upper(name) from products;
select lower(sku_code) from products;
select length(name) from products;

/* Now let's see substring; it is used to extract some portion from your string.
substring(text, location, length)
*/

select substring('Brother in arms', 1,7);
select name, SUBSTR(sku_code,1,2) from products;
select name, lower(substring(sku_code,1,2)) from products;
select name, lower(substring(sku_code,1,2)) as sku_code_lower from products;

/* Next set of functions are
left() and right() both have a use case similar to substring
*/

select left(sku_code,2) from products;
select right(sku_code,6) from products;

/*Some other functions are concat()
concat joins 2 strings together. 
*/

select  concat(name, ' ', category) from products;
select concat_ws(' : ', name, category) as product_with_category from products;

/* now lets see trim() and replace()
trim() - this function will remove all spaces
replace() - this function will replace anything you want
*/

select trim('   brother   ');
select name, replace(sku_code,left(sku_code,2), 'GG') from products;