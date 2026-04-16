-- 1. Xóa bảng nếu tồn tại
DROP TABLE IF EXISTS CUSTOMERS;

-- 2. Tạo bảng
CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50),
    LastPurchaseDate DATE,
    Status VARCHAR(20),
    Gender VARCHAR(10),
    DateOfBirth DATE,
    Points INT,
    Address VARCHAR(255)
);

-- 3. Thêm dữ liệu mẫu (có bẫy dữ liệu)
INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status)
VALUES
(N'Nguyễn Văn A', 'anv@gmail.com', N'Hà Nội', '2025-05-20', 'Active'),
(N'Trần Thị B', 'btt@gmail.com', N'Hà Nội', '2026-02-10', 'Active'),
(N'Lê Văn C', NULL, N'Hà Nội', '2025-01-15', 'Active'),      -- NULL email
(N'Phạm Minh D', 'dpm@gmail.com', N'Hà Nội', '2024-12-01', 'Locked'), -- bị khóa
(N'Hoàng An E', 'eha@gmail.com', N'TP HCM', '2025-03-01', 'Active');

-- 4. Kiểm tra dữ liệu ban đầu
SELECT * FROM CUSTOMERS;

-- 5. Lấy danh sách theo yêu cầu của sếp
SELECT FullName, Email
FROM CUSTOMERS
WHERE City = N'Hà Nội'
  AND LastPurchaseDate < '2025-10-01'
  AND Email IS NOT NULL
  AND Status = 'Active';