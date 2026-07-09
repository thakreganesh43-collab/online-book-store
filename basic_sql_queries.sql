-- Create Database
CREATE DATABASE OnlineBookstore;

-- Switch to the database
\c OnlineBookstore;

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

DROP TABLE IF EXISTS Customers;
CREATE TABLE Customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);

DROP TABLE IF EXISTS Orders;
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

--1 Retrieve all the book in the'Fiction' genre
SELECT * FROM Books
WHERE genre = 'Fiction';

--2 find the book they published after 1950
SELECT * FROM Books
WHERE published_year>1950;

--3List of the customer from Canada
SELECT * FROM Customers
WHERE country = 'Canada';

--4 show orders pplaced in november  2023
SELECT * FROM  Orders
WHERE order_date BETWEEN '2023-01-01' AND '2023-01-30';
4
--5 retrieve total stock of book available
SELECT SUM(stock) AS book_stock
FROM Books;

--6 find the detail of most expensive book
SELECT * FROM Books 
ORDER BY price DESC 
LIMIT 1;

--7 Show all the customer order book by more tha 1
SELECT * FROM Orders
WHERE quantity>1;

--8 Retrieve all order where the total amount axceed the 20$
SELECT * FROM Orders
WHERE total_amount>20;

--9 List all the genre available in the books table
SELECT DISTINCT genre FROM Books;

--10 Find the book with the  lowest stock
SELECT * FROM Books
ORDER by stock ASC
LIMIT 1;

--11 Calculate the total revenue generate from the all orders
SELECT SUM(total_amount)AS total_revenue
FROM Orders;

--ADVANCE QUESTION

--1 Retrieve the total number of book sold for each genre
SELECT b.genre, SUM(o.quantity) AS total_books_sold
FROM Books b
JOIN Orders o
ON b.book_id = o.book_id
GROUP BY b.genre;
