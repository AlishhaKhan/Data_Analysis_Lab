/* Test 1
 Create a database named flipkart_db and then create a table with;
product ID - Serial
name - String
sku_code - String
price - number
stock_quantity - number
Is available - Boolean
category - String
added_on - Date
last_update - Date
*/

create table products(
product_id serial primary key,
name varchar(100) not null,
sku_code char(8) unique not null,
price numeric(10,2) default 0 check (price >= 0),
stock_quantity int default 0 check (stock_quantity >=0),
is_available boolean default TRUE,
category text not null,
added_on date default current_date,
last_update Timestamp default now()
);

Insert into products (name, sku_code, price, stock_quantity, is_available, category)
Values
('Wireless Mouse', 'WM123456', 699.99, 50, TRUE, 'Electronics'),
('Bluetooth Speaker', 'BS234567', 1499.00, 30, TRUE, 'Electronics'),
('Laptop Stand', 'LS345678', 799.50, 20, TRUE, 'Accessories'),
('USB-C Hub', 'UC456789', 1299.99, 15, TRUE, 'Accessories'),
('Notebook', 'NB567890', 99.99, 100, TRUE, 'Stationary'),
('Pen Set', 'PS678901', 199.00, 200, FALSE, 'Stationary'),
('Coffee Mug', 'CM789012', 299.00, 75, FALSE, 'Home & Kitchen'),
('LED Desk Lamp', 'DL890123', 899.00, 40, TRUE, 'Home & Kitchen'),
('Yoga Mat', 'YM901234', 499.00, 25, TRUE, 'Fitness'),
('Water Bottle', 'WM12345', 349.00, 60, TRUE, 'Fitness');

select * from products;