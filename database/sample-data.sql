USE TechStoreDB;
GO

-- =========================
-- 1. Tạo tài khoản Admin + Customer
-- =========================
INSERT INTO Users (full_name, email, password, phone, address, role) VALUES
(N'Admin TechStore', 'admin@techstore.com', '123456', '0901000000', N'Hà Nội', 'ADMIN'),
(N'Nguyễn Văn An', 'an@gmail.com', '123456', '0901111111', N'Quận 1, TP.HCM', 'CUSTOMER'),
(N'Trần Thị Bình', 'binh@gmail.com', '123456', '0902222222', N'Quận 7, TP.HCM', 'CUSTOMER'),
(N'Lê Văn Cường', 'cuong@gmail.com', '123456', '0903333333', N'Cầu Giấy, Hà Nội', 'CUSTOMER');
GO

-- =========================
-- 2. Danh mục sản phẩm
-- =========================
INSERT INTO Categories (category_name, description) VALUES
(N'Điện thoại', N'Smartphone các hãng'),
(N'Laptop', N'Laptop văn phòng, gaming'),
(N'Tablet', N'Máy tính bảng'),
(N'Phụ kiện', N'Tai nghe, sạc, ốp lưng, chuột, bàn phím'),
(N'Đồng hồ thông minh', N'Smartwatch các hãng');
GO

-- =========================
-- 3. Sản phẩm
-- =========================

-- Điện thoại (category_id = 1)
INSERT INTO Products (product_name, price, quantity, description, image, category_id) VALUES
(N'iPhone 15 Pro Max 256GB', 29990000, 50, N'Chip A17 Pro, Camera 48MP, Titanium Design, USB-C', 'https://cdn2.cellphones.com.vn/insecure/rs:fill:0:358/q:90/plain/https://cellphones.com.vn/media/catalog/product/i/p/iphone-15-pro-max_3.png', 1),
(N'iPhone 15 128GB', 19990000, 80, N'Chip A16 Bionic, Dynamic Island, Camera 48MP', 'https://cdn2.cellphones.com.vn/insecure/rs:fill:0:358/q:90/plain/https://cellphones.com.vn/media/catalog/product/i/p/iphone-15_1.png', 1),
(N'Samsung Galaxy S24 Ultra', 31990000, 40, N'Chip Snapdragon 8 Gen 3, Camera 200MP, S Pen, AI', 'https://cdn2.cellphones.com.vn/insecure/rs:fill:0:358/q:90/plain/https://cellphones.com.vn/media/catalog/product/s/s/ss-s24-ultra-702.png', 1),
(N'Samsung Galaxy A55 5G', 9990000, 100, N'Chip Exynos 1480, Camera 50MP, Pin 5000mAh', 'https://cdn2.cellphones.com.vn/insecure/rs:fill:0:358/q:90/plain/https://cellphones.com.vn/media/catalog/product/s/a/samsung-galaxy-a55-5g.png', 1),
(N'Xiaomi 14 Ultra', 23990000, 30, N'Chip Snapdragon 8 Gen 3, Camera Leica 50MP', '', 1),
(N'OPPO Find X7 Ultra', 22990000, 25, N'Chip Dimensity 9300, Camera Hasselblad', '', 1);

-- Laptop (category_id = 2)
INSERT INTO Products (product_name, price, quantity, description, image, category_id) VALUES
(N'MacBook Air M3 13 inch', 27990000, 35, N'Chip Apple M3, RAM 8GB, SSD 256GB, Pin 18 giờ', 'https://cdn2.cellphones.com.vn/insecure/rs:fill:0:358/q:90/plain/https://cellphones.com.vn/media/catalog/product/m/a/macbook-air-m3-13-2024.png', 2),
(N'MacBook Pro M3 Pro 14 inch', 49990000, 20, N'Chip M3 Pro, RAM 18GB, SSD 512GB, Màn Liquid Retina XDR', '', 2),
(N'Lenovo ThinkPad X1 Carbon Gen 11', 32990000, 15, N'Intel Core i7-1365U, RAM 16GB, SSD 512GB, 14 inch 2.8K', '', 2),
(N'ASUS ROG Strix G16 2024', 35990000, 20, N'Intel Core i9-14900HX, RTX 4060, RAM 16GB, SSD 1TB', '', 2),
(N'Acer Nitro V Gaming', 18990000, 40, N'Intel Core i5-13420H, RTX 4050, RAM 8GB, SSD 512GB', '', 2),
(N'HP Pavilion 15', 15990000, 50, N'Intel Core i5-1335U, RAM 8GB, SSD 512GB, 15.6 inch FHD', '', 2);

-- Tablet (category_id = 3)
INSERT INTO Products (product_name, price, quantity, description, image, category_id) VALUES
(N'iPad Air M2 11 inch', 16990000, 45, N'Chip Apple M2, Màn Liquid Retina, Apple Pencil Pro', '', 3),
(N'iPad Pro M4 11 inch', 28990000, 25, N'Chip M4, Màn OLED Tandem, Ultra Retina XDR', '', 3),
(N'Samsung Galaxy Tab S9 FE', 9990000, 60, N'Chip Exynos 1380, Màn 10.9 inch, S Pen đi kèm', '', 3);

-- Phụ kiện (category_id = 4)
INSERT INTO Products (product_name, price, quantity, description, image, category_id) VALUES
(N'AirPods Pro 2 USB-C', 5990000, 100, N'Chống ồn chủ động, Âm thanh không gian, Chip H2', '', 4),
(N'Samsung Galaxy Buds3 Pro', 4990000, 80, N'Chống ồn AI, Âm thanh 360, Pin 7 giờ', '', 4),
(N'Chuột Logitech MX Master 3S', 2490000, 60, N'Cảm biến 8000 DPI, Kết nối 3 thiết bị, Sạc USB-C', '', 4),
(N'Bàn phím cơ Keychron K8 Pro', 2290000, 40, N'Switch Gateron, Bluetooth 5.1, Hot-swappable, RGB', '', 4),
(N'Sạc nhanh Anker 65W GaN', 790000, 150, N'3 cổng (2 USB-C + 1 USB-A), GaN II, Sạc laptop', '', 4);

-- Đồng hồ thông minh (category_id = 5)
INSERT INTO Products (product_name, price, quantity, description, image, category_id) VALUES
(N'Apple Watch Series 9 GPS 45mm', 10990000, 35, N'Chip S9, Màn Always-on Retina, Đo SpO2, ECG', '', 5),
(N'Samsung Galaxy Watch 6 Classic', 8990000, 30, N'Chip Exynos W930, Viền xoay, BIA, Đo huyết áp', '', 5),
(N'Xiaomi Watch S3', 3490000, 50, N'GPS, AMOLED 1.43 inch, Pin 15 ngày, 150+ bài tập', '', 5);
GO

-- =========================
-- KIỂM TRA DỮ LIỆU
-- =========================
SELECT 'Users' AS [Bang], COUNT(*) AS [So luong] FROM Users
UNION ALL
SELECT 'Categories', COUNT(*) FROM Categories
UNION ALL
SELECT 'Products', COUNT(*) FROM Products;
GO

-- =========================
-- TÀI KHOẢN TEST
-- =========================
-- Admin:    admin@techstore.com / 123456
-- Customer: an@gmail.com / 123456
-- Customer: binh@gmail.com / 123456
-- Customer: cuong@gmail.com / 123456
