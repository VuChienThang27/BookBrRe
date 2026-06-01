TRUNCATE TABLE Payment, ReturnedItem, Return, BorrowItem, Borrow, Book, Reader RESTART IDENTITY CASCADE;

INSERT INTO Reader (email, tel, fullname, note) VALUES 
('reader1@gmail.com', 123456789, 'Nguyen Van A', 'Regular'),
('reader2@gmail.com', 987654321, 'Tran Thi B', 'VIP'),
('reader3@gmail.com', 555555555, 'Le Van C', 'Student');

INSERT INTO Book (name, author, price) VALUES 
('Java Programming', 'Author X', 100),
('Clean Code', 'Robert C. Martin', 150),
('Design Patterns', 'GoF', 200),
('Head First Java', 'Kathy Sierra', 120),
('Spring Boot in Action', 'Craig Walls', 180);

-- Độc giả 1 (ID=1) mượn 2 sách
INSERT INTO Borrow (totalAmont, BorrowDate, idReader) VALUES 
(2, CURRENT_DATE - 10, 1);

INSERT INTO BorrowItem (name, status, idBorrow, idBook) VALUES 
('Java Programming', 'Borrowed', 1, 1),
('Clean Code', 'Borrowed', 1, 2);

-- Độc giả 2 (ID=2) mượn 1 sách
INSERT INTO Borrow (totalAmont, BorrowDate, idReader) VALUES 
(1, CURRENT_DATE - 5, 2);

INSERT INTO BorrowItem (name, status, idBorrow, idBook) VALUES 
('Design Patterns', 'Borrowed', 2, 3);
