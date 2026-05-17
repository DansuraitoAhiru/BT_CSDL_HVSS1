CREATE DATABASE book_management;
USE book_management;
CREATE TABLE Books (
    BookID INT PRIMARY KEY,
    Title NVARCHAR(255),
    Author NVARCHAR(255),
    Price DECIMAL(10,2),
    PublicationDate DATE
);
INSERT INTO books (BookID, Title, Author, Price, PublicationDate)
VALUES
(1, 'Harry Potter', 'J.K. Rowling', 19.99, '1997-06-26'),
(2, 'The Alchemist', 'Paulo Coelho', 65.50, '1988-04-15'),
(3, 'Clean Code', 'Robert C. Martin', 50.75, '2008-08-01'),
(4, 'Atomic Habits', 'James Clear', 22.40, '2018-10-16'),
(5, 'Sherlock Holmes', 'Arthur Conan Doyle', 18.20, '1892-10-14');

SELECT * FROM Books;
SELECT Title, Author FROM Books WHERE Price > 50;