CREATE DATABASE ECommerce_DB;

USE ECommerce_DB;

-- Database Schema & Constraints (DDL)

CREATE TABLE [Customers] (
  [Customer_ID] int PRIMARY KEY IDENTITY(1, 1),
  [Full_Name] nvarchar(100) NOT NULL,
  [Email] nvarchar(100) UNIQUE NOT NULL,
  [Phone] nvarchar(20) UNIQUE NOT NULL,
  [City] nvarchar(30) NOT NULL DEFAULT 'Cairo',
  [Address] nvarchar(150) NOT NULL,
  [Created_at] datetime NOT NULL DEFAULT (GETDATE())
);

CREATE TABLE [Products] (
  [Product_ID] int PRIMARY KEY IDENTITY(1, 1),
  [Product_Name] nvarchar(100) NOT NULL,
  [Category] nvarchar(50) NOT NULL,
  [Price] decimal(10,2) NOT NULL CHECK ([Price] > 0),
  [Stock_Quantity] int NOT NULL DEFAULT (0) CHECK ([Stock_Quantity] >= 0)
);

CREATE TABLE [Orders] (
  [Order_ID] int PRIMARY KEY IDENTITY(1, 1),
  [Customer_ID] int NOT NULL,
  [Order_Date] datetime NOT NULL DEFAULT (GETDATE()),
  [Order_Status] nvarchar(50) NOT NULL DEFAULT 'Pending'
      CHECK ([Order_Status] IN ('Completed', 'Pending', 'Cancelled', 'Processing', 'Shipped')),
  [Total_Amount] decimal(10,2) NOT NULL DEFAULT (0.00) CHECK ([Total_Amount] >= 0),
  CONSTRAINT FK_Orders_Customers FOREIGN KEY ([Customer_ID]) REFERENCES [Customers]([Customer_ID])
);

CREATE TABLE [Order_Items] (
  [Order_item_ID] int PRIMARY KEY IDENTITY(1, 1),
  [Order_ID] int NOT NULL,
  [Product_ID] int NOT NULL,
  [Quantity] int NOT NULL DEFAULT (1) CHECK ([Quantity] > 0),
  [Unit_Price] decimal(10,2) NOT NULL CHECK ([Unit_Price] > 0),
  CONSTRAINT FK_OrderItems_Orders FOREIGN KEY ([Order_ID]) REFERENCES [Orders]([Order_ID]),
  CONSTRAINT FK_OrderItems_Products FOREIGN KEY ([Product_ID]) REFERENCES [Products]([Product_ID])
);

CREATE TABLE [Payments] (
  [Payment_ID] int PRIMARY KEY IDENTITY(1, 1),
  [Order_ID] int NOT NULL,
  [Payment_Date] datetime NOT NULL DEFAULT (GETDATE()),
  [Payment_Method] nvarchar(50) NOT NULL DEFAULT 'Cash'
      CHECK ([Payment_Method] IN ('Cash', 'Wallet', 'Credit_Card', 'Debit_Card', 'Bank_Transfer')),
  [Amount_Paid] decimal(10,2) NOT NULL CHECK ([Amount_Paid] >= 0),
  [Payment_Status] nvarchar(50) NOT NULL DEFAULT 'Pending'
      CHECK ([Payment_Status] IN ('Paid', 'Refunded', 'Failed', 'Pending')),
  CONSTRAINT FK_Payments_Orders FOREIGN KEY ([Order_ID]) REFERENCES [Orders]([Order_ID])
);

-- Sample Data Insertion (DML)

-- 1. Insert sample records into Customers
INSERT INTO Customers (Full_Name, Email, Phone, City, Address)
VALUES 
(N'أحمد محمود حسن', 'ahmed.mahmoud@gmail.com', '01012345678', N'Cairo', N'15 شارع عباس العقاد، مدينة نصر'),
(N'سارة إبراهيم علي', 'sara.ibrahim@yahoo.com', '01123456789', N'Giza', N'22 شارع التحرير، الدقي'),
(N'محمد طارق السيد', 'm.tarek@outlook.com', '01234567890', N'Alexandria', N'10 طريق الجيش، سيدي جابر'),
(N'نورهان خالد مصطفى', 'nourhan.khaled@gmail.com', '01545678901', N'Mansoura', N'8 شارع الجمهورية، المنصورة'),
(N'كريم عادل فؤاد', 'karim.adel@gmail.com', '01098765432', N'Cairo', N'45 شارع التسعين، التجمع الخامس'),
(N'مريم سامي عبد الله', 'mariam.samy@gmail.com', '01187654321', N'Tanta', N'12 شارع البحر، طنطا');

-- 2. Insert sample records into Products
INSERT INTO Products (Product_Name, Category, Price, Stock_Quantity)
VALUES 
(N'لابتوب Lenovo IdeaPad 3', N'Electronics', 18500.00, 12),
(N'سماعة بلوتوث Sony WH-CH520', N'Electronics', 2400.00, 25),
(N'ماوس لاسلكي Logitech M185', N'Accessories', 450.00, 40),
(N'تيشيرت قطن سادة - أسود', N'Clothing', 350.00, 50),
(N'حذاء رياضي Running Pro', N'Footwear', 1200.00, 8),
(N'ساعة ذكية Smart Fit Band 7', N'Electronics', 1650.00, 15),
(N'حقيبة ظهر للابتوب 15.6 بوصة', N'Accessories', 650.00, 4);

-- 3. Insert sample records into Orders
INSERT INTO Orders (Customer_ID, Order_Date, Order_Status, Total_Amount)
VALUES 
(1, '2026-12-01 10:30:00', 'Completed', 18950.00),
(2, '2026-12-03 14:15:00', 'Completed', 2400.00),
(3, '2026-12-05 18:45:00', 'Shipped', 1550.00),
(1, '2026-12-08 11:20:00', 'Processing', 1650.00),
(4, '2026-12-10 16:00:00', 'Pending', 1300.00),
(5, '2026-12-12 20:10:00', 'Cancelled', 1200.00);

-- 4. Insert sample records into Order_Items
INSERT INTO Order_Items (Order_ID, Product_ID, Quantity, Unit_Price)
VALUES 
(1, 1, 1, 18500.00),
(1, 3, 1, 450.00),
(2, 2, 1, 2400.00),
(3, 5, 1, 1200.00),
(3, 4, 1, 350.00),
(4, 6, 1, 1650.00),
(5, 7, 2, 650.00),
(6, 5, 1, 1200.00);

-- 5. Insert sample records into Payments
INSERT INTO Payments (Order_ID, Payment_Date, Payment_Method, Amount_Paid, Payment_Status)
VALUES 
(1, '2026-12-01 10:35:00', 'Credit_Card', 18950.00, 'Paid'),
(2, '2026-12-03 14:20:00', 'Wallet', 2400.00, 'Paid'),
(3, '2026-12-05 18:50:00', 'Cash', 1550.00, 'Pending'),
(4, '2026-12-08 11:25:00', 'Bank_Transfer', 1650.00, 'Paid'),
(5, '2026-12-10 16:05:00', 'Cash', 1300.00, 'Pending'),
(6, '2026-12-12 20:15:00', 'Debit_Card', 1200.00, 'Refunded');

-- Analytical & Operational Queries (DQL)

-- 1. Retrieve all customers ordered by registration date (newest first)
SELECT Customer_ID, Full_Name, Email, Phone, City, Created_At
FROM Customers
ORDER BY Created_At DESC;

-- 2. List all products with low-stock alerts (less than 10 units)
SELECT 
    Product_ID,
    Product_Name,
    Category,
    Price,
    Stock_Quantity,
    CASE 
        WHEN Stock_Quantity < 10 THEN N'مخزون منخفض'
        ELSE N'متوفر'
    END AS Stock_Status
FROM Products
ORDER BY Stock_Quantity ASC;

-- 3. Retrieve order details along with customer name and city
SELECT 
    O.Order_ID,
    C.Full_Name AS Customer_Name,
    C.City,
    O.Order_Date,
    O.Order_Status,
    O.Total_Amount
FROM Orders O
INNER JOIN Customers C ON O.Customer_ID = C.Customer_ID
ORDER BY O.Order_Date DESC;

-- 4. Retrieve line-item details for each order including quantity and subtotal
SELECT 
    O.Order_ID,
    C.Full_Name AS Customer_Name,
    P.Product_Name,
    OI.Quantity,
    OI.Unit_Price,
    (OI.Quantity * OI.Unit_Price) AS Subtotal
FROM Order_Items OI
INNER JOIN Orders O ON OI.Order_ID = O.Order_ID
INNER JOIN Customers C ON O.Customer_ID = C.Customer_ID
INNER JOIN Products P ON OI.Product_ID = P.Product_ID
ORDER BY O.Order_ID;

-- 5. Retrieve payment method and status for all orders (including unpaid orders)
SELECT 
    O.Order_ID,
    C.Full_Name AS Customer_Name,
    O.Total_Amount,
    P.Payment_Method,
    P.Amount_Paid,
    P.Payment_Status,
    P.Payment_Date
FROM Orders O
INNER JOIN Customers C ON O.Customer_ID = C.Customer_ID
LEFT JOIN Payments P ON O.Order_ID = P.Order_ID;

-- 6. Calculate total orders and total spending per customer
SELECT 
    C.Customer_ID,
    C.Full_Name,
    C.City,
    COUNT(O.Order_ID) AS Total_Orders,
    ISNULL(SUM(O.Total_Amount), 0) AS Total_Spent
FROM Customers C
LEFT JOIN Orders O ON C.Customer_ID = O.Customer_ID
GROUP BY C.Customer_ID, C.Full_Name, C.City
ORDER BY Total_Spent DESC;

-- 7. Calculate total collected revenue (Paid) grouped by payment method
SELECT 
    Payment_Method,
    COUNT(Payment_ID) AS Transactions_Count,
    SUM(Amount_Paid) AS Total_Collected
FROM Payments
WHERE Payment_Status = 'Paid'
GROUP BY Payment_Method
ORDER BY Total_Collected DESC;