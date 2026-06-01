-- Create Tables based on Class Diagram Models

CREATE TABLE Reader (
    idCard SERIAL PRIMARY KEY,
    email VARCHAR(100),
    tel INTEGER,
    fullname VARCHAR(100),
    note TEXT
);

CREATE TABLE Book (
    ID SERIAL PRIMARY KEY,
    name VARCHAR(200),
    author VARCHAR(100),
    price INTEGER
);

CREATE TABLE Borrow (
    ID SERIAL PRIMARY KEY,
    totalAmont INTEGER,
    BorrowDate DATE,
    idReader INTEGER REFERENCES Reader(idCard)
);

CREATE TABLE BorrowItem (
    ID SERIAL PRIMARY KEY,
    name VARCHAR(200),
    status VARCHAR(50),
    idBorrow INTEGER REFERENCES Borrow(ID),
    idBook INTEGER REFERENCES Book(ID)
);

CREATE TABLE Return (
    ID SERIAL PRIMARY KEY,
    ReturnDate DATE,
    idReader INTEGER REFERENCES Reader(idCard)
);

CREATE TABLE ReturnedItem (
    IID SERIAL PRIMARY KEY,
    name VARCHAR(200),
    ReturnedDate DATE,
    fee INTEGER,
    idReturn INTEGER REFERENCES Return(ID)
);

CREATE TABLE Payment (
    id SERIAL PRIMARY KEY,
    Amount INTEGER,
    idReturn INTEGER REFERENCES Return(ID),
    idReader INTEGER REFERENCES Reader(idCard)
);

-- Insert Demo Data
INSERT INTO Reader (email, tel, fullname, note) VALUES ('reader1@gmail.com', 123456789, 'Nguyen Van A', 'No note');
INSERT INTO Book (name, author, price) VALUES ('Java Programming', 'Author X', 100);
INSERT INTO Borrow (totalAmont, BorrowDate, idReader) VALUES (1, CURRENT_DATE, 1);
INSERT INTO BorrowItem (name, status, idBorrow, idBook) VALUES ('Java Programming', 'Borrowed', 1, 1);

