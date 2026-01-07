CREATE DATABASE online_book_store;
USE online_book_store;
SELECT * FROM orders;
SELECT * FROM books;
SELECT * FROM customers;

# --1) Retrive all the books in the "fiction" genere
SELECT * FROM books
WHERE Genre="FICTION";

# --2) Find books publish after the year 1950
SELECT * FROM books
WHERE Published_Year>1950;

# --3) List all the customers in Canada
SELECT * FROM customers
WHERE country='Canada';

# --4) Show orders placed in november2023
SELECT * FROM orders
WHERE Order_Date between"2023-11-01"and '2023-11-30';

#--5)Retrive total stock of books available 
SELECT SUM(Stock) AS Total_stock
FROM books;

#--6) Find the details of most expensive book
SELECT * FROM books
ORDER BY Price DESC LIMIT 1;

#-- 7)Show all customers who ordered more than 1 quantity of books 
SELECT * FROM orders
WHERE Quantity>1;

#--8) Retrive all orders where the total amount exceeds $20
SELECT * FROM orders
WHERE Total_Amount>20;

#--9) List all genere available in the books table
SELECT DISTINCT genre FROM books;

#--10)Find the book with lowest stock
SELECT *FROM books
ORDER BY stock LIMIT 1;
 
 #--11)Calculate the total revenue generated from all orders
 SELECT sum(Total_Amount) AS Revenue FROM orders;
 
 #### ADVANCED QUARIES ####
 #---12) Retrive the total number of books sold for each genre
  SELECT * FROM orders;
 SELECT * FROM books;
 
 SELECT b.Genre, SUM(o.Quantity ) AS Book_sold
 FROM orders o
 JOIN books b ON o.book_id = b.book_id
 GROUP BY b.Genre;
 
 #--13)Find the average price of books in "fantacy"genre
 SELECT AVG(price)AS Avg_price
 FROM books
 WHERE Genre ="Fantacy";
 
 #---14) LIST CUSTOMERS WHO HAVE PLACED AT LEAST 2 ORDERS
 
SELECT * FROM orders;
SELECT * FROM books;
SELECT * FROM customers;
USE online_book_store;

SELECT o.Customer_ID,c.name,COUNT(o.Order_ID)AS Order_count
FROM  orders o
JOIN Customers c ON o.Customer_ID = c.Customer_ID
GROUP BY o.Customer_ID, c.name
HAVING COUNT(Order_ID) >= 2;


#---15)find the most frequently ordered book 
SELECT * FROM orders;
SELECT * FROM books;

SELECT o.Book_ID,b.Title,COUNT(o.Order_ID) AS order_count
FROM orders o
JOIN  books b ON o.book_id=b.book_id
GROUP BY o.Book_ID ,b.Title
ORDER BY order_count DESC LIMIT 1;


#---16)Show the top 3 books of "Fantasy genre"
SELECT * FROM books
WHERE genre='Fantasy'
ORDER BY price DESC LIMIT 3;

#---17) Retrive the total quantity of books sold by each author
USE online_book_store;
SELECT b.author,SUM(o.Quantity) AS TOTAL_BOOKS_SOLD
FROM orders o
JOIN book b ON o.book_id=b.book_id
GROUP BY b.author;


#--18) List the citys where customers who spent iver $30are located
SELECT * FROM orders;
SELECT * FROM books;
SELECT * FROM customers;

SELECT DISTINCT c.City,Total_Amount
FROM orders o
JOIN customers c ON o.Customer_ID=c.Customer_ID
WHERE o.Total_Amount>30;


#--19) find the customer who spent the most on order
SELECT * FROM orders;
SELECT * FROM books;
SELECT * FROM customers;

SELECT C.Name,C.Customer_ID,SUM(O.Total_Amount)AS Total_spent
FROM orders o
JOIN customers c ON o.Customer_ID=c.Customer_ID
GROUP BY c.Customer_ID,C.Name
ORDER BY  Total_spent DESC LIMIT 5;




#--20) calculate the stock remaining after fufilling all orders
SELECT * FROM orders;
SELECT * FROM books;
SELECT * FROM customers;

SELECT B.Book_ID,B.Title,B.Stock,COALESCE(SUM(QUANTITY),0)AS ORDER_QUANTITY
FROM books b LEFT JOIN orders o ON B.Book_ID=o.Book_ID
GROUP BY B.Book_ID,B.Title, B.Stock;


