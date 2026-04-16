-- 1. Tạo bảng sản phẩm
CREATE TABLE PRODUCTS (
ProductID INT PRIMARY KEY,
ProductName VARCHAR(100),
Category VARCHAR(50),
OriginalPrice DECIMAL(18, 2)
)
-- 2. Chèn dữ liệu mau (Gom ca Diện tử va Thực pham)
INSERT INTO PRODUCTS (ProductID, ProductName, Category,
OriginalPrice)
VALUES
(1, 'iPhone 15', 'Electronics', 20000000),
(2, 'Samsung Refrigerator', 'Electronics', 15000000),
(3, 'Water Spinach', 'Food', 10000),
(4, 'Filtered Fresh Milk 4', 'Food', 28000);

-- 3. ĐOẠN CODE GÂY HỒNG DU LIỆU (lôi của thực tập sinh)
-- Hãy phân tích xem tại sao Tên này lại làm "bay màu lợi
-- lợi nhuận của siêu thị?"
UPDATE PRODUCTS
SET OriginalPrice = OriginalPrice * 0.9;

-- (Gợi ý: Anh ấy đã quên mất điều gì ở cuối câu lệnh?
/* Thiếu mệnh đề WHERE
Lệnh UPDATE nếu không có WHERE sẽ áp dụng cho TẤT CẢ các dòng trong bảng
Nghĩa là:
Không chỉ Electronics
Mà cả Food, Milk, tất cả đều bị giảm giá*/

-- viết lại đúng
UPDATE PRODUCTS
SET OriginalPrice = OriginalPrice * 0.9
WHERE Category = 'Electronics';