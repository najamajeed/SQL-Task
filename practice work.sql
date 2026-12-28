-- DROP DATABASE IF EXISTS route_mart;
-- CREATE DATABASE route_mart;
-- USE route_mart;
-- select*from products;


-- select

-- -- 1. Display all records from the orders table.
  select * from orders;
-- -- 2. Display only product name, brand and price from the products table.
 select product_name,brand,price from products;
-- -- 3. Display only customer name, city and amount from the orders table.
select customer_name,city,amount from orders;
-- -- 4. Display product name, category and stock from the products table.
 select product_name,category,stock from products;

-- -- where

-- -- 1. Display products that belong to the Grocery category.
select * from products  where category='Grocery';
-- -- 2. Find products manufactured by Logitech.
 select * from products where brand='logitech';
-- -- 3. Display products with a price greater than 2,000.
select*from products where price>2000;
-- -- 4. Find products with stock less than 100.
select * from products where stock<100;
-- -- 5. Display orders placed by customers from Kochi.
 select customer_name,city from orders where city='kochi';
-- -- 6. Find orders where the payment mode is UPI.
-- select * from orders where payment_mode='UPI';
-- -- 7. Display orders with the status Cancelled.
-- select * from orders where status='cancelled';
-- -- 8. Find orders placed after 1st March 2025.
-- select *from orders where order_date>'2025-03-01';
-- -- 9. Display products with a rating greater than 4.2.
-- select product_name,rating from products where rating>4.2;
-- -- 10. Find orders where the quantity is greater than 2.
-- select * from orders where quantity>2;
-- -- 11. Display products with a price between 500 and 2,500.
-- select  product_name,price from products where price between 500 and 2500;
-- -- 12. Find orders placed in January 2025.
-- select * from orders where order_date between '2025-01-01' and '2025-01-31';
-- -- 13. Display orders that are neither Cancelled nor Returned.
-- select * from orders where status in ('cancelled' ,'returned');

-- -- order by

-- -- 1. Display products from highest price to lowest price.
 select product_name,price from products order by price desc;
-- -- 2. Arrange products alphabetically by product name.
-- select * from products order by product_name asc;
-- -- 3. Display orders from the oldest to the newest.
-- select * from orders order by order_date asc;
-- -- 4. Arrange orders based on amount, highest first.
-- select * from orders order by amount desc;
-- -- 5. Display products based on rating, highest first.
-- select * from products order by rating desc;
-- -- 6. Arrange customers alphabetically by name.
-- select * from orders order by customer_name asc;
-- -- 7. Display products based on stock, lowest first.
-- select * from products order by stock asc;

-- -- limit

-- -- 1. Display the 3 cheapest products.
-- select * from products order by price asc limit 3;
-- -- 2. Display the 5 products with the highest stock.
-- select* from products order by stock desc limit 5;
-- -- 3. Display the latest 5 orders.
-- select * from orders order by order_date desc limit 5;
-- -- 4. Display the 3 orders with the highest amount.
-- select * from orders order by amount desc limit 3;
-- -- 5. Display any 5 records from the orders table.
-- select * from orders order by order_id limit 5;
-- -- 6. Find the 3 products with the lowest ratings.
-- select * from products order by rating asc limit 3;

-- -- group by

-- -- 1. Find the number of products available under each brand.
-- SELECT brand, COUNT(*) AS total_products FROM products GROUP BY brand;
-- -- 2. Find the average price of products in each category.
-- select category,avg(price) as average_price from products group by category;
-- -- 3. Calculate the total stock available under each category.
-- select category,sum(stock) as total_stock from products group by category;
-- -- 4. Find the highest-priced product in each category.
-- select category,max(price) as  highest_price from products group by category;
-- -- 5. Count the number of orders placed from each city.
-- select city,count(*) number_of_orders from orders group by city;
-- -- 6. Find the total order amount for each payment mode.
-- select payment_mode,sum(amount) from orders group by payment_mode; 
-- -- 7. Count the number of orders under each status.
-- select status,count(*) from orders group by status;
-- -- 8. Find the total quantity ordered in each category.
-- select category, sum(quantity) from orders group by category;
-- -- 9. Find the total amount spent by each customer.
-- select customer_name,sum(amount) from orders group by customer_name;
-- -- 10. Find the average order amount for each city.
-- select city,avg(amount) from orders group by city;
-- -- 11. Count the number of products launched in each year.
-- select launch_year,count(*) from products group by launch_year;
-- -- 12. Find the total quantity ordered by each customer.
select customer_name,quantity from orders group by customer_name;

-- -- having

-- 1. Find categories having more than 3 products.
SELECT category, COUNT(*) 
FROM products
GROUP BY category
 HAVING COUNT(*) > 3;
-- 2. Find brands having more than 1 product.
 select brand,count(*) from products group by brand having count(*) >1; 
-- 3. Display cities having more than 3 orders.
 select city,count(*) from orders group by city having count(*) >3;
-- 4. Find payment modes where the total order amount is greater than ■5,000.
 select payment_mode,sum(amount) from orders group by payment_mode having sum(amount)>5000; 
-- 5. Display categories where the average product rating is greater than 4.2.
 select category ,avg(rating) from products group by category having avg(rating)>4.2;
-- 6. Find customers who have placed more than 2 orders.
 select customer_name ,count(*) from orders group by customer_name having count(*) >=2;
-- 7. Display cities where the total order amount is greater than ■5,000.
 select city,sum(amount) from orders group by city having sum(amount)>5000;
-- 8. Find categories where the total stock is greater than 200.
-- 9. Display customers whose total ordered quantity is greater than 5.

-- group by,having,oder by

-- 1. Find the number of orders placed by each city using only UPI payments.
select city,payment_mode, count(*) from orders where payment_mode="upi" group by city;
-- 2. Display cities having more than 2 UPI orders.
select city, count(*) from orders where payment_mode="upi" group by city having count(*) >=2;
-- 3. Find the total order amount for each city, considering only Delivered orders.
select city,sum(amount) from orders where status="delivered" group by city;
-- 4. Display cities where the total amount of Delivered orders is greater than ■3,000.
select city, sum(amount) from orders where status="delivered" group by city having sum(amount) >3000;
