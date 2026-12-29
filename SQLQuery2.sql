IF DB_ID('LibraryDB') IS NULL
    CREATE DATABASE LibraryDB;
GO

USE LibraryDB;
GO


DROP TABLE IF EXISTS Borrowings;
DROP TABLE IF EXISTS Books;
DROP TABLE IF EXISTS Members;
DROP TABLE IF EXISTS Authors;
GO



CREATE TABLE Authors (
    AuthorId INT PRIMARY KEY IDENTITY(1,1),
    AuthorName VARCHAR(100) NOT NULL,
    Country VARCHAR(50) NOT NULL
);
GO



CREATE TABLE Books (
    BookId INT PRIMARY KEY IDENTITY(1,1),
    BookTitle VARCHAR(150) NOT NULL,
    AuthorId INT NOT NULL,
    Category VARCHAR(50) NOT NULL,
    Price DECIMAL(10,2) NOT NULL CHECK (Price > 0),
    AvailableCopies INT NOT NULL CHECK (AvailableCopies >= 0),

    FOREIGN KEY (AuthorId)
    REFERENCES Authors(AuthorId)
);
GO



CREATE TABLE Members (
    MemberId INT PRIMARY KEY IDENTITY(1,1),
    MemberName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    City VARCHAR(50) NOT NULL,
    JoiningDate DATE DEFAULT GETDATE(),
    IsActive BIT DEFAULT 1
);
GO



CREATE TABLE Borrowings (
    BorrowId INT PRIMARY KEY IDENTITY(1,1),
    MemberId INT NOT NULL,
    BookId INT NOT NULL,
    BorrowDate DATE NOT NULL,
    DueDate DATE NOT NULL,
    ReturnDate DATE NULL,
    FineAmount DECIMAL(10,2) DEFAULT 0
        CHECK (FineAmount >= 0),

    FOREIGN KEY (MemberId)
    REFERENCES Members(MemberId),

    FOREIGN KEY (BookId)
    REFERENCES Books(BookId)
);
GO



INSERT INTO Authors (AuthorName, Country)
VALUES
('James Clear', 'USA'),
('Robert Martin', 'USA'),
('A P J Abdul Kalam', 'India'),
('J K Rowling', 'UK'),
('Morgan Housel', 'USA'),
('Chetan Bhagat', 'India'),
('Paulo Coelho', 'Brazil'),
('George Orwell', 'UK');
GO



INSERT INTO Books
(BookTitle, AuthorId, Category, Price, AvailableCopies)
VALUES
('Atomic Habits', 1, 'Self Help', 550, 10),
('Clean Code', 2, 'Programming', 850, 5),
('Clean Architecture', 2, 'Programming', 950, 3),
('Wings of Fire', 3, 'Biography', 350, 12),
('Ignited Minds', 3, 'Motivation', 300, 8),
('Harry Potter 1', 4, 'Fiction', 650, 6),
('Harry Potter 2', 4, 'Fiction', 700, 4),
('Psychology of Money', 5, 'Finance', 450, 15),
('Five Point Someone', 6, 'Fiction', 250, 7),
('Two States', 6, 'Fiction', 300, 0),
('The Alchemist', 7, 'Fiction', 400, 9),
('The Pilgrimage', 7, 'Fiction', 500, 2);
GO


INSERT INTO Members
(MemberName, Email, City, JoiningDate)
VALUES
('Rahul', 'rahul@example.com', 'Hyderabad', '2025-01-10'),
('Ayesha', 'ayesha@example.com', 'Chennai', '2025-02-15'),
('Vikram', 'vikram@example.com', 'Mumbai', '2025-03-20'),
('Sneha', 'sneha@example.com', 'Hyderabad', '2025-04-12'),
('Arjun', 'arjun@example.com', 'Bangalore', '2025-05-18'),
('Fatima', 'fatima@example.com', 'Pune', '2025-06-25'),
('Kiran', 'kiran@example.com', 'Hyderabad', '2025-07-14'),
('Divya', 'divya@example.com', 'Chennai', '2025-08-30'),
('Imran', 'imran@example.com', 'Mumbai', '2025-09-11'),
('Neha', 'neha@example.com', 'Delhi', '2025-10-22');
GO



INSERT INTO Borrowings
(MemberId, BookId, BorrowDate, DueDate, ReturnDate, FineAmount)
VALUES
(1, 1, '2026-01-01', '2026-01-15', '2026-01-14', 0),
(2, 2, '2026-01-03', '2026-01-17', '2026-01-20', 30),
(3, 4, '2026-01-05', '2026-01-19', NULL, 0),
(4, 3, '2026-01-07', '2026-01-21', '2026-01-25', 40),
(1, 5, '2026-02-01', '2026-02-15', '2026-02-12', 0),
(5, 6, '2026-02-03', '2026-02-17', NULL, 0),
(6, 7, '2026-02-05', '2026-02-19', '2026-02-22', 30),
(7, 8, '2026-02-07', '2026-02-21', '2026-02-20', 0),
(2, 1, '2026-03-01', '2026-03-15', NULL, 0),
(3, 9, '2026-03-03', '2026-03-17', '2026-03-20', 30),
(4, 2, '2026-03-05', '2026-03-19', NULL, 0),
(8, 4, '2026-03-07', '2026-03-21', '2026-03-21', 0),
(1, 8, '2026-04-01', '2026-04-15', '2026-04-20', 50),
(5, 3, '2026-04-03', '2026-04-17', NULL, 0),
(6, 11, '2026-04-05', '2026-04-19', '2026-04-18', 0);
GO



SELECT * FROM Authors;
SELECT * FROM Books;
SELECT * FROM Members;
SELECT * FROM Borrowings;



SELECT COUNT(*) AS TotalAuthors FROM Authors;
SELECT COUNT(*) AS TotalBooks FROM Books;
SELECT COUNT(*) AS TotalMembers FROM Members;
SELECT COUNT(*) AS TotalBorrowings FROM Borrowings;

SELECT COUNT(*) AS UnreturnedBooks
FROM Borrowings
WHERE ReturnDate IS NULL;

SELECT COUNT(*) AS MembersNeverBorrowed
FROM Members M
WHERE NOT EXISTS (
    SELECT 1 FROM Borrowings B
    WHERE B.MemberId = M.MemberId
);

SELECT COUNT(*) AS BooksNeverBorrowed
FROM Books B
WHERE NOT EXISTS (
    SELECT 1 FROM Borrowings BR
    WHERE BR.BookId = B.BookId
);

SELECT COUNT(*) AS AuthorsWithoutBooks
FROM Authors A
WHERE NOT EXISTS (
    SELECT 1 FROM Books B
    WHERE B.AuthorId = A.AuthorId
);

SELECT SUM(FineAmount) AS TotalFines
FROM Borrowings;

SELECT COUNT(*) AS CrossJoinRows
FROM Members CROSS JOIN Books;

SELECT COUNT(DISTINCT Category) AS TotalCategories
FROM Books;


SELECT * FROM Authors;


SELECT BookTitle, Price FROM Books;


SELECT * FROM Books WHERE Category = 'Fiction';


SELECT * FROM Books WHERE Price > 500;


SELECT * FROM Books WHERE Price BETWEEN 300 AND 700;


SELECT * FROM Members WHERE City = 'Hyderabad';


SELECT * FROM Members
WHERE City IN ('Hyderabad', 'Chennai');


SELECT * FROM Members WHERE MemberName LIKE 'A%';


SELECT * FROM Books WHERE BookTitle LIKE '%Clean%';


SELECT * FROM Books WHERE AvailableCopies < 5;


SELECT * FROM Books WHERE AvailableCopies = 0;


SELECT TOP 5 * FROM Books ORDER BY Price DESC;


SELECT DISTINCT Category FROM Books;


SELECT * FROM Books ORDER BY Price DESC;


SELECT * FROM Members
WHERE JoiningDate > '2025-06-01';

SELECT * FROM Borrowings WHERE ReturnDate IS NULL;


SELECT * FROM Borrowings WHERE FineAmount > 0;


SELECT B.BookTitle, BR.BorrowDate
FROM Books B
JOIN Borrowings BR ON B.BookId = BR.BookId
WHERE BR.BorrowDate >= '2026-02-01'
AND BR.BorrowDate < '2026-03-01';




SELECT B.BookTitle, A.AuthorName
FROM Books B
INNER JOIN Authors A ON B.AuthorId = A.AuthorId;


SELECT B.BookTitle, A.AuthorName, A.Country
FROM Books B
INNER JOIN Authors A ON B.AuthorId = A.AuthorId;


SELECT M.MemberName, B.BookTitle
FROM Members M
JOIN Borrowings BR ON M.MemberId = BR.MemberId
JOIN Books B ON BR.BookId = B.BookId;


SELECT M.MemberName, B.BookTitle, BR.BorrowDate
FROM Members M
JOIN Borrowings BR ON M.MemberId = BR.MemberId
JOIN Books B ON BR.BookId = B.BookId;


SELECT M.MemberName, B.BookTitle, BR.FineAmount
FROM Members M
JOIN Borrowings BR ON M.MemberId = BR.MemberId
JOIN Books B ON BR.BookId = B.BookId
WHERE BR.FineAmount > 0;


SELECT M.MemberName, B.BookTitle
FROM Members M
JOIN Borrowings BR ON M.MemberId = BR.MemberId
JOIN Books B ON BR.BookId = B.BookId
WHERE M.City = 'Hyderabad';


SELECT M.MemberName, B.BookTitle
FROM Members M
JOIN Borrowings BR ON M.MemberId = BR.MemberId
JOIN Books B ON BR.BookId = B.BookId
WHERE B.Category = 'Programming';


SELECT M.MemberName, B.BookTitle, A.AuthorName, BR.BorrowDate
FROM Members M
JOIN Borrowings BR ON M.MemberId = BR.MemberId
JOIN Books B ON BR.BookId = B.BookId
JOIN Authors A ON B.AuthorId = A.AuthorId;


SELECT M.MemberName, BR.BorrowId, BR.BorrowDate
FROM Members M
LEFT JOIN Borrowings BR ON M.MemberId = BR.MemberId;


SELECT M.*
FROM Members M
LEFT JOIN Borrowings BR ON M.MemberId = BR.MemberId
WHERE BR.BorrowId IS NULL;


SELECT B.BookTitle, BR.BorrowDate
FROM Books B
LEFT JOIN Borrowings BR ON B.BookId = BR.BookId;


SELECT B.*
FROM Books B
LEFT JOIN Borrowings BR ON B.BookId = BR.BookId
WHERE BR.BorrowId IS NULL;


SELECT A.*
FROM Authors A
LEFT JOIN Books B ON A.AuthorId = B.AuthorId
WHERE B.BookId IS NULL;




SELECT A.AuthorName, B.BookTitle
FROM Books B
RIGHT JOIN Authors A ON B.AuthorId = A.AuthorId;


SELECT M.MemberName, BR.BorrowId
FROM Borrowings BR
RIGHT JOIN Members M ON BR.MemberId = M.MemberId;


SELECT A.AuthorName, B.BookTitle
FROM Authors A
FULL OUTER JOIN Books B ON A.AuthorId = B.AuthorId;


SELECT A.AuthorName, B.BookTitle
FROM Authors A
FULL OUTER JOIN Books B ON A.AuthorId = B.AuthorId
WHERE A.AuthorId IS NULL OR B.BookId IS NULL;




SELECT M1.MemberName AS Member1,
       M2.MemberName AS Member2,
       M1.City
FROM Members M1
JOIN Members M2
ON M1.City = M2.City
AND M1.MemberId < M2.MemberId;


SELECT B1.BookTitle AS Book1,
       B2.BookTitle AS Book2,
       B1.AuthorId
FROM Books B1
JOIN Books B2
ON B1.AuthorId = B2.AuthorId
AND B1.BookId < B2.BookId;


SELECT M.MemberName, B.BookTitle
FROM Members M CROSS JOIN Books B;




SELECT COUNT(*) AS TotalBooks FROM Books;


SELECT SUM(AvailableCopies) AS TotalCopies FROM Books;


SELECT MAX(Price) AS HighestPrice FROM Books;


SELECT MIN(Price) AS LowestPrice FROM Books;


SELECT AVG(Price) AS AveragePrice FROM Books;


SELECT SUM(FineAmount) AS TotalFines FROM Borrowings;


SELECT City, COUNT(*) AS TotalMembers
FROM Members GROUP BY City;


SELECT Category, COUNT(*) AS TotalBooks
FROM Books GROUP BY Category;


SELECT Category, AVG(Price) AS AveragePrice
FROM Books GROUP BY Category;


SELECT A.AuthorName, COUNT(B.BookId) AS TotalBooks
FROM Authors A
LEFT JOIN Books B ON A.AuthorId = B.AuthorId
GROUP BY A.AuthorId, A.AuthorName;


SELECT M.MemberName, COUNT(BR.BorrowId) AS TotalBorrowings
FROM Members M
LEFT JOIN Borrowings BR ON M.MemberId = BR.MemberId
GROUP BY M.MemberId, M.MemberName;


SELECT M.MemberName, COUNT(BR.BorrowId) AS TotalBorrowings
FROM Members M
JOIN Borrowings BR ON M.MemberId = BR.MemberId
GROUP BY M.MemberId, M.MemberName
HAVING COUNT(BR.BorrowId) > 1;


SELECT Category, COUNT(*) AS TotalBooks
FROM Books GROUP BY Category
HAVING COUNT(*) > 2;


SELECT M.MemberName, COALESCE(SUM(BR.FineAmount), 0) AS TotalFine
FROM Members M
LEFT JOIN Borrowings BR ON M.MemberId = BR.MemberId
GROUP BY M.MemberId, M.MemberName;


WITH BookCounts AS (
    SELECT B.BookTitle, COUNT(BR.BorrowId) AS BorrowCount
    FROM Books B
    LEFT JOIN Borrowings BR ON B.BookId = BR.BookId
    GROUP BY B.BookId, B.BookTitle
)
SELECT * FROM BookCounts
WHERE BorrowCount = (SELECT MAX(BorrowCount) FROM BookCounts);


SELECT SUM(Price * AvailableCopies) AS InventoryValue
FROM Books;


SELECT MAX(Price) AS SecondHighestPrice
FROM Books
WHERE Price < (SELECT MAX(Price) FROM Books);


SELECT * FROM Books
WHERE Price > (SELECT AVG(Price) FROM Books);


SELECT B.*
FROM Books B
WHERE B.Price = (
    SELECT MAX(B2.Price)
    FROM Books B2
    WHERE B2.Category = B.Category
);


SELECT M.MemberName
FROM Members M
JOIN Borrowings BR ON M.MemberId = BR.MemberId
JOIN Books B ON BR.BookId = B.BookId
GROUP BY M.MemberId, M.MemberName
HAVING COUNT(DISTINCT B.Category) > 1;


SELECT M.MemberName
FROM Members M
WHERE EXISTS (
    SELECT 1 FROM Borrowings BR
    WHERE BR.MemberId = M.MemberId
)
AND NOT EXISTS (
    SELECT 1 FROM Borrowings BR
    WHERE BR.MemberId = M.MemberId
    AND BR.FineAmount > 0
);


SELECT M.MemberName, B.BookTitle, BR.DueDate
FROM Borrowings BR
JOIN Members M ON BR.MemberId = M.MemberId
JOIN Books B ON BR.BookId = B.BookId
WHERE BR.ReturnDate IS NULL
AND BR.DueDate < '2026-12-29';


SELECT M.MemberName, B.BookTitle,
       DATEDIFF(DAY, BR.DueDate, '2026-12-29') AS OverdueDays,
       DATEDIFF(DAY, BR.DueDate, '2026-12-29') * 10 AS PendingFine
FROM Borrowings BR
JOIN Members M ON BR.MemberId = M.MemberId
JOIN Books B ON BR.BookId = B.BookId
WHERE BR.ReturnDate IS NULL
AND BR.DueDate < '2026-12-29';


WITH AuthorCounts AS (
    SELECT A.AuthorName, COUNT(BR.BorrowId) AS BorrowCount
    FROM Authors A
    LEFT JOIN Books B ON A.AuthorId = B.AuthorId
    LEFT JOIN Borrowings BR ON B.BookId = BR.BookId
    GROUP BY A.AuthorId, A.AuthorName
)
SELECT * FROM AuthorCounts
WHERE BorrowCount = (SELECT MAX(BorrowCount) FROM AuthorCounts);


SELECT TOP 3
       M.MemberId, M.MemberName,
       COUNT(BR.BorrowId) AS BorrowingCount
FROM Members M
LEFT JOIN Borrowings BR ON M.MemberId = BR.MemberId
GROUP BY M.MemberId, M.MemberName
ORDER BY BorrowingCount DESC, M.MemberId ASC;


SELECT
    M.MemberName,
    M.City,
    B.BookTitle,
    A.AuthorName,
    BR.BorrowDate,
    BR.DueDate,
    BR.ReturnDate,
    BR.FineAmount,
    CASE
        WHEN BR.ReturnDate IS NOT NULL
             AND BR.ReturnDate <= BR.DueDate
            THEN 'Returned on Time'
        WHEN BR.ReturnDate IS NOT NULL
             AND BR.ReturnDate > BR.DueDate
            THEN 'Returned Late'
        WHEN BR.ReturnDate IS NULL
             AND BR.DueDate < '2026-12-29'
            THEN 'Overdue'
        ELSE 'Currently Borrowed'
    END AS BorrowStatus
FROM Borrowings BR
JOIN Members M ON BR.MemberId = M.MemberId
JOIN Books B ON BR.BookId = B.BookId
JOIN Authors A ON B.AuthorId = A.AuthorId;


INSERT INTO Authors (AuthorName, Country)
VALUES ('Robin Sharma', 'Canada');

DECLARE @NewAuthorId INT = SCOPE_IDENTITY();


INSERT INTO Books
(BookTitle, AuthorId, Category, Price, AvailableCopies)
VALUES
('The 5 AM Club', @NewAuthorId, 'Self Help', 600, 10),
('The Monk Who Sold His Ferrari',
 @NewAuthorId, 'Self Help', 450, 8);


INSERT INTO Members (MemberName, Email, City)
VALUES
('Zaid', 'zaid@example.com', 'Hyderabad'),
('Kavya', 'kavya@example.com', 'Bangalore');


INSERT INTO Borrowings
(MemberId, BookId, BorrowDate, DueDate, ReturnDate)
SELECT M.MemberId, B.BookId,
       '2026-12-20', '2027-01-03', NULL
FROM Members M
CROSS JOIN Books B
WHERE M.MemberName = 'Zaid'
AND B.BookTitle = 'The 5 AM Club';




UPDATE Books SET Price = 650
WHERE BookTitle = 'Atomic Habits';


UPDATE Books SET Price = Price * 1.10
WHERE Category = 'Programming';


UPDATE Books SET Price = Price * 0.95
WHERE Category = 'Fiction';


UPDATE Members SET City = 'Bangalore'
WHERE MemberName = 'Rahul';


UPDATE Members SET IsActive = 0
WHERE MemberName = 'Neha';


UPDATE Books SET AvailableCopies = AvailableCopies + 5
WHERE BookTitle = 'Clean Code';


UPDATE Books SET AvailableCopies = 10
WHERE BookTitle = 'Two States';


UPDATE Books SET AvailableCopies = AvailableCopies - 1
WHERE BookTitle = 'The 5 AM Club';


UPDATE Borrowings SET ReturnDate = '2026-01-25'
WHERE BorrowId = 3;


UPDATE Borrowings
SET FineAmount =
    CASE
        WHEN ReturnDate > DueDate
        THEN DATEDIFF(DAY, DueDate, ReturnDate) * 10
        ELSE 0
    END
WHERE BorrowId = 3;




DELETE FROM Members
WHERE MemberName = 'Kavya';


DELETE FROM Members
WHERE IsActive = 0
AND NOT EXISTS (
    SELECT 1 FROM Borrowings BR
    WHERE BR.MemberId = Members.MemberId
);

DELETE FROM Books
WHERE BookTitle = 'The Pilgrimage';

DELETE FROM Authors
WHERE NOT EXISTS (
    SELECT 1 FROM Books B
    WHERE B.AuthorId = Authors.AuthorId
);

DELETE FROM Borrowings
WHERE ReturnDate < '2026-02-01';

BEGIN TRY
    DELETE FROM Authors
    WHERE AuthorName = 'James Clear';
END TRY
BEGIN CATCH
    SELECT
        ERROR_NUMBER() AS ErrorNumber,
        ERROR_MESSAGE() AS ErrorMessage;
END CATCH;
GO

SELECT * FROM Authors;
SELECT * FROM Books;
SELECT * FROM Members;
SELECT * FROM Borrowings;

PRINT 'LIBRARY MANAGEMENT SYSTEM PROJECT COMPLETED';
GO
