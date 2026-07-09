--Advance question for SQL
SELECT * FROM Books;
SELECT * FROM customers;
SELECT * FROM Orders;

--1 Retrieve the total number of book sold for each genre
SELECT b.genre, SUM(o.quantity) AS total_books_sold
FROM Orders o
JOIN Books b ON o.book_id = b.book_id
GROUP BY b.genre;

--2Find the average price of books in the 'fantasy' genre
SELECT AVG(price) AS avg_price
FROM Books
WHERE genre = 'Fantasy';

--3List customer who have placed atleast 2 orders
SELECT o.customer_id,c.name,COUNT(o.Order_id) AS order_count
FROM orders o 
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY o.customer_id , c.name
HAVING COUNT(order_id)>= 2;

--4 find most frequently order book
SELECT o.Book_id, b.title ,COUNT(o.order_id) AS order_count
FROM  orders o
JOIN books b ON o.book_id = b.book_id
GROUP BY o.Book_id,b.title
ORDER BY order_count DESC LIMIT 1 ;

--5 show the top 3 most expensive book of fantasy genre 
SELECT * FROM Books
WHERE genre = 'Fantasy'
ORDER BY price DESC LIMIT 3;

--6 Retrieve the total quantity of books sold by each auther
SELECT b.author,SUM(o.quantity) AS TOTAL_BOOK_SOLD
FROM orders o 
JOIN books b ON b.book_id = o.book_id
GROUP BY b.author;

--7 List the city where customber who spent over  30$ are located
SELECT DISTINCT c.city , total_amount
FROM orders o
JOIN customers c  ON o.customer_id = c.customer_id
WHERE o.total_amount>30;

--8 Find the customer who spent the most on orders
SELECT  c.customer_id, c.name,SUM(o.total_amount) AS total_spent
FROM orders o 
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_id , c.name
ORDER BY total_spent DESC limit 1 ;

--9 calculate the stock remaining after fulfilling all orders
SELECT b.book_id,
       b.stock,
	   b.stock- SUM(o.quantity),
	   b.stock,
	   SUM(o.quantity) AS sold_quantity
FROM books b
JOIN orders o ON b.book_id = o.book_id
GROUP BY b.book_id,b.stock;

