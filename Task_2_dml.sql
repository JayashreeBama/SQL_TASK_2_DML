USE library;

-- already created library database and created 5 tables author, book, loan, publisher, student
-- i alredy added data for student so in this file i will insert data for other tables using DML commands

INSERT INTO Author (author_id, name, country) VALUES
(1, 'J.K. Rowling', 'United Kingdom'),
(2, 'George Orwell', 'United Kingdom'),
(3, 'Chetan Bhagat', 'India'),
(4, 'Agatha Christie', 'United Kingdom'),
(5, 'Kalki Krishnamurthy', 'India');

INSERT INTO Publisher (publisher_id, name, location) VALUES
(1, 'Penguin Books', 'London'),
(2, 'HarperCollins', 'New York'),
(3, 'Rupa Publications', 'Delhi'),
(4, 'Hachette India', 'Mumbai'),
(5, 'Macmillan Publishers', 'Chennai');

INSERT INTO Book (book_id, title, author_id, publisher_id) VALUES
(1, 'Harry Potter and the Sorcerer\'s Stone', 1, 1),
(2, '1984', 2, 2),
(3, 'Five Point Someone', 3, 3),
(4, 'Murder on the Orient Express', 4, 4),
(5, 'Ponniyin Selvan', 5, 5);

INSERT INTO Loan (loan_id, student_id, book_id, loan_date, return_date) VALUES
(101, 1, 1, '2025-08-01', '2025-08-15'),
(102, 2, 2, '2025-08-02', '2025-08-16'),
(103, 3, 3, '2025-08-03', NULL),
(104, 4, 4, '2025-08-04', '2025-08-18'),
(105, 5, 5, '2025-08-05', NULL);

UPDATE loan SET student_id = 2 WHERE loan_id = 104;

DELETE FROM Loan WHERE book_id = 2;
DELETE FROM Book WHERE book_id = 2;

SELECT * FROM loan;

SELECT title FROM book WHERE book_id>2;

