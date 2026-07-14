-- Sample students
INSERT INTO Student (StudentID, FirstName, LastName, Email) VALUES
(1, 'Naruto', 'Uzumaki', 'naruto.uzumaki@konoha.edu'),
(2, 'Mikasa', 'Ackerman', 'mikasa.ackerman@shiganshina.edu'),
(3, 'Edward', 'Elric', 'edward.elric@amestris.edu'),
(4, 'Usagi', 'Tsukino', 'usagi.tsukino@moonkingdom.edu');

-- Sample items
INSERT INTO Item (ItemID, ItemName, Category, Status) VALUES
(1, 'Sharingan Cam 3000', 'camera', 'checked out'),
(2, 'Rasengan Laptop Pro', 'laptop', 'available'),
(3, 'Kamehameha Mic', 'microphone', 'available'),
(4, 'Alchemist Projector', 'projector', 'maintenance'),
(5, 'Titan Shifter Laptop', 'laptop', 'checked out'),
(6, 'Moonlight Camera', 'camera', 'available');

-- Sample loans
INSERT INTO Loan (LoanID, StudentID, ItemID, CheckoutDate, ExpectedReturnDate, ActualReturnDate) VALUES
(1, 1, 1, '2026-07-01', '2026-07-08', NULL),
(2, 2, 5, '2026-07-03', '2026-07-10', NULL),
(3, 3, 2, '2026-06-20', '2026-06-27', '2026-06-26'),
(4, 4, 3, '2026-06-25', '2026-07-02', '2026-07-01'),
(5, 1, 6, '2026-07-05', '2026-07-12', NULL),
(6, 2, 4, '2026-06-15', '2026-06-22', '2026-06-20');
