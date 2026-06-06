-- Create Database
CREATE DATABASE OnlineBookstore;

use onlinebookstore;
-- Switch to the database
-- \c OnlineBookstore;

-- Create Tables
DROP TABLE IF EXISTS Books;
CREATE TABLE Books (
    Book_ID SERIAL PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10, 2),
    Stock INT
);
DROP TABLE IF EXISTS customers;
CREATE TABLE Customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);
DROP TABLE IF EXISTS orders;
CREATE TABLE Orders (
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10, 2)
);

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

-- 1.Retrive all book in the fiction genre--

select * 
from books
where genre = 'fiction';

-- 2) Find books published after the year 1950

select * 
from books
where published_year > 1950
order by published_year desc;


-- 3) List all customers from the Canada

select * 
from customers
where country = 'canada';

-- 4) Show orders placed in November 2023

select * 
from orders
where order_date between '2023-11-01' and '2023-11-30'
order by order_date asc ;

-- 5) Retrieve the total stock of books available

select sum(stock) as total_stock
from books;

-- 6) Find the details of the most expensive book

SELECT 
    title, price
FROM
    books
ORDER BY price DESC
LIMIT 1;

-- 7) Show all customers who ordered more than 1 quantity of a book

select * 
from orders
where quantity > 1;

-- 8-- ) Retrieve all orders where the total amount exceeds $20

select * 
from orders
where total_amount > 20
order by total_amount asc;

-- 9) List all genres available in the Books table

select  distinct genre from books;

-- 10) Find the book with the lowest stock

select * from books order by stock 
limit 1;

-- 11) Calculate the total revenue generated from all orders

select sum(total_amount) as revanue from orders;

-- Advance Queries

-- 1) Retrieve the total number of books sold for each genre

select books.genre,sum(orders.quantity) as total_revenue
from books join orders
on books.book_id = orders.book_id
group by books.genre
order by total_revenue desc;

-- 2) Find the average price of books in the "Fantasy" genre

select genre,avg(price) as average_price from books
where genre = 'fantasy'
group by genre;

-- 3) List customers who have placed at least 2 orders

select customers.name,orders.customer_id,count(*) as total_orders
from customers join orders
using(customer_id)
group by customer_id
having count(*) = 2
order by customer_id asc;

-- 4) Find the most frequently ordered book

select books.title,orders.book_id, count(order_id) as order_count 
from books join orders
using(book_id)
group by  book_id
order by order_count desc limit 1;

-- 5) Show the top 3 most expensive books of 'Fantasy' Genre

select * 
from books 
where genre = 'fantasy'
order by price desc limit 3;

select *
from
(select genre,price,
dense_rank() over(partition by genre order by price desc) as rnk
from books) as a
where genre = 'fantasy'
limit 3;
 
-- 6) Retrieve the total quantity of books sold by each author

select books.author,sum(orders.quantity) as total
from books join orders
using(book_id)
group by books.author
order by books.author desc;

-- 7) List the cities where customers who spent over $30 are located

select distinct customers.city,orders.total_amount
from customers join orders
using(customer_id)
where total_amount >30
order by total_amount asc;

-- 8) Find the customer who spent the most on orders

select customers.customer_id,customers.name,orders.quantity,sum(orders.total_amount) as total_spent
from customers join orders
using(customer_id)
group by customers.customer_id,customers.name,orders.quantity
order by total_spent desc
limit 1;

-- 9) Calculate the stock remaining after fulfilling all orders

select books.book_id,books.title,books.stock,coalesce(sum(orders.quantity),0) as order_quantity
from books left join orders
using(book_id)
group by book_id;











