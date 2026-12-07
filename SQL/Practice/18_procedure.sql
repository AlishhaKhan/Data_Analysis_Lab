/* Procedures
A procedure is a block of SQL code that performs a series of operations, 
like inserting, updating, deleting or selecting data, and is stored in the database.
*/
select * from products;

/* Benefits
Reusability- write once, use many times
Security-logic is stored in db, no need to give direct access to all tables
faster execution-compiled and stored on db server
encapsulation-hide complex logic in one callable block
multi-step operations-perform multiple queries like inserting + update + log creation in one
*/

-- Create a procedure for adding a new product in the database.

insert into products(name, sku_code, price, stock_quantity, category)
values(p_name, p_sku, p_price, p_qty, p_category);


create procedure add_product(
p_name varchar,
p_sku char(8),
p_price numeric,
p_qty int,
p_category text
)
language plpgsql
as $$
begin
insert into products(name, sku_code, price, stock_quantity, category)
values(p_name, p_sku, p_price, p_qty, p_category);

raise notice 'Products added successfully!';
end;
$$;

call add_product('bottle', 'bo12356', 234.00, 45, 'Fitness');

select * from products;
