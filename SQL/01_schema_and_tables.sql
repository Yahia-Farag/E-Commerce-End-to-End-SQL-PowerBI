CREATE DATABASE ECommerce_AE_DB;

USE ECommerce_AE_DB;

CREATE TABLE [Customers] (
  [Customer_ID] int PRIMARY KEY IDENTITY(1, 1),
  [Full_Name] nvarchar(100) NOT NULL,
  [Email] nvarchar(100) UNIQUE NOT NULL,
  [Phone] nvarchar(20) UNIQUE NOT NULL,
  [City] nvarchar(30) NOT NULL DEFAULT 'Cairo',
  [Address] nvarchar(150) NOT NULL,
  [Created_at] datetime NOT NULL DEFAULT (GETDATE()),
  [Gender] nvarchar(10),
  [Birth_Date] date
)
GO

CREATE TABLE [Products] (
  [Product_ID] int PRIMARY KEY IDENTITY(1, 1),
  [Product_Name] nvarchar(100) NOT NULL,
  [Category] nvarchar(50) NOT NULL,
  [Price] decimal(10,2) NOT NULL,
  [Stock_Quantity] int NOT NULL DEFAULT (0),
  [Sub_Category] nvarchar(50) NOT NULL,
  [Cost_Price] decimal(10,2) NOT NULL
)
GO

CREATE TABLE [Orders] (
  [Order_ID] int PRIMARY KEY IDENTITY(1, 1),
  [Customer_ID] int NOT NULL,
  [Order_Date] datetime NOT NULL DEFAULT (GETDATE()),
  [Order_Status] nvarchar(255) CHECK ([Order_Status] IN ('Completed', 'Pending', 'Cancelled', 'Processing', 'Shipped')) NOT NULL DEFAULT 'Pending',
  [Total_Amount] decimal(10,2) NOT NULL DEFAULT (0),
  [Shipping_Cost] decimal(10,2) NOT NULL DEFAULT (0),
  [Sales_Channel] nvarchar(20) NOT NULL DEFAULT 'Website'
)
GO

CREATE TABLE [Order_Items] (
  [Order_item_ID] int PRIMARY KEY IDENTITY(1, 1),
  [Order_ID] int NOT NULL,
  [Product_ID] int NOT NULL,
  [Quantity] int NOT NULL DEFAULT (1),
  [Unit_Price] decimal(10,2) NOT NULL,
  [Discount_Amount] decimal(10,2) NOT NULL DEFAULT (0)
)
GO

CREATE TABLE [Payments] (
  [Payment_ID] int PRIMARY KEY IDENTITY(1, 1),
  [Order_ID] int NOT NULL,
  [Payment_Date] datetime NOT NULL DEFAULT (GETDATE()),
  [Payment_Method] nvarchar(255) CHECK ([Payment_Method] IN ('Cash', 'Wallet', 'Credit_Card', 'Debit_Card', 'Bank_Transfer')) NOT NULL DEFAULT 'Cash',
  [Amount_Paid] decimal(10,2) NOT NULL,
  [Payment_Status] nvarchar(255) CHECK ([Payment_Status] IN ('Paid', 'Refunded', 'Failed', 'Pending')) NOT NULL DEFAULT 'Pending'
)
GO
