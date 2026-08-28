-- Student table: stores basic info about each student who borrows equipment
CREATE TABLE Student (
    StudentID INTEGER PRIMARY KEY,
    FirstName TEXT NOT NULL,
    LastName TEXT NOT NULL,
    Email TEXT NOT NULL UNIQUE
);

-- Item table: stores each piece of equipment available to lend
CREATE TABLE Item (
    ItemID INTEGER PRIMARY KEY,
    ItemName TEXT NOT NULL,
    Category TEXT NOT NULL,
    Status TEXT NOT NULL
);

-- Loan table: records each time a student borrows an item
-- StudentID and ItemID are foreign keys, they link back to the other two tables
CREATE TABLE Loan (
    LoanID INTEGER PRIMARY KEY,
    StudentID INTEGER NOT NULL,
    ItemID INTEGER NOT NULL,
    CheckoutDate TEXT NOT NULL,
    ExpectedReturnDate TEXT NOT NULL,
    ActualReturnDate TEXT,
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (ItemID) REFERENCES Item(ItemID)
);