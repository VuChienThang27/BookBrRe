-- Thêm lịch sử mượn và đã trả hoàn tất cho Độc giả 3 (để fill dữ liệu cho Return, ReturnedItem, Payment)

-- Độc giả 3 đã từng mượn 1 sách trong quá khứ
INSERT INTO Borrow (totalAmont, BorrowDate, idReader) VALUES 
(1, CURRENT_DATE - 20, 3);

-- Sách này hiện tại có trạng thái 'Returned' (Đã trả)
INSERT INTO BorrowItem (name, status, idBorrow, idBook) VALUES 
('Head First Java', 'Returned', 3, 4);

-- Thêm vào bảng Return (Phiếu trả sách)
INSERT INTO Return (ReturnDate, idReader) VALUES 
(CURRENT_DATE - 2, 3);

-- Thêm vào bảng ReturnedItem (Chi tiết cuốn sách được trả trong phiếu)
INSERT INTO ReturnedItem (name, ReturnedDate, fee, idReturn) VALUES 
('Head First Java', CURRENT_DATE - 2, 50, 1);

-- Thêm vào bảng Payment (Biên lai thanh toán phí cho phiếu trả quyển sách đó)
INSERT INTO Payment (Amount, idReturn, idReader) VALUES 
(50, 1, 3);

