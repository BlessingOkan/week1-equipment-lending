-- 1. List all students
SELECT StudentID, FirstName, LastName, Email
FROM Student;

-- 2. List all items and their current status
SELECT ItemID, ItemName, Category, Status
FROM Item;

-- 3. Show all loans with student name, item name, checkout date, and expected return date
SELECT
    Student.FirstName,
    Student.LastName,
    Item.ItemName,
    Loan.CheckoutDate,
    Loan.ExpectedReturnDate
FROM Loan
JOIN Student ON Loan.StudentID = Student.StudentID
JOIN Item ON Loan.ItemID = Item.ItemID;

-- 4. List everything one specific student has borrowed (example: Naruto, StudentID 1)
SELECT
    Item.ItemName,
    Loan.CheckoutDate,
    Loan.ExpectedReturnDate,
    Loan.ActualReturnDate
FROM Loan
JOIN Item ON Loan.ItemID = Item.ItemID
WHERE Loan.StudentID = 1;

-- 5. List all items currently checked out, with the borrower's name
SELECT
    Item.ItemName,
    Student.FirstName,
    Student.LastName
FROM Loan
JOIN Item ON Loan.ItemID = Item.ItemID
JOIN Student ON Loan.StudentID = Student.StudentID
WHERE Loan.ActualReturnDate IS NULL;