USE TechStoreDB;
GO

UPDATE Products SET image = 'images/products/dell-inspiron-15.jpg' WHERE product_id = 1;
UPDATE Products SET image = 'images/products/iphone-13.jpg' WHERE product_id = 2;
UPDATE Products SET image = 'images/products/tai-nghe-bluetooth.jpg' WHERE product_id = 3;
UPDATE Products SET image = 'images/products/chuot-logitech-g102.png' WHERE product_id = 4;
UPDATE Products SET image = 'images/products/macbook-air-m1.jpg' WHERE product_id = 5;
UPDATE Products SET image = 'images/products/product-06.jpg' WHERE product_id = 6;
UPDATE Products SET image = 'images/products/product-07.jpg' WHERE product_id = 7;
UPDATE Products SET image = 'images/products/product-08.jpg' WHERE product_id = 8;
UPDATE Products SET image = 'images/products/lenovo-loq.jpg' WHERE product_id = 9;
UPDATE Products SET image = 'images/products/product-10.jpg' WHERE product_id = 10;
UPDATE Products SET image = 'images/products/samsung-z-flip5.jpg' WHERE product_id = 11;
UPDATE Products SET image = 'images/products/product-12.jpg' WHERE product_id = 12;
UPDATE Products SET image = 'images/products/product-13.png' WHERE product_id = 13;
UPDATE Products SET image = 'images/products/product-14.jpg' WHERE product_id = 14;
UPDATE Products SET image = 'images/products/product-15.jpg' WHERE product_id = 15;
UPDATE Products SET image = 'images/products/chuot-razer.jpg' WHERE product_id = 16;
UPDATE Products SET image = 'images/products/product-17.jpg' WHERE product_id = 17;
UPDATE Products SET image = 'images/products/ssd-wd-green.jpg' WHERE product_id = 18;
UPDATE Products SET image = 'images/products/loa-marshall.jpg' WHERE product_id = 19;
GO

-- Kiểm tra kết quả
SELECT product_id, product_name, image FROM Products ORDER BY product_id;
GO
