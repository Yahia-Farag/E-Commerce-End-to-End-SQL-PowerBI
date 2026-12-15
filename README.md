# 🛒 E-Commerce Relational Database Design & SQL Implementation

A normalized relational database schema and end-to-end SQL Server implementation for an e-commerce platform, covering entity-relationship modeling, schema constraints, sample data population, and analytical/operational queries.

---

## 📌 Project Overview

This repository demonstrates the complete database lifecycle from conceptual design to analytical querying:
- **Database Modeling:** Designed a normalized 5-table relational schema (`3NF`) handling customers, product inventory, orders, line-item order details, and payment transactions.
- **Data Integrity:** Enforced business rules using `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `DEFAULT`, and `CHECK` constraints.
- **SQL Development:** Wrote modular T-SQL scripts covering **DDL** (schema creation), **DML** (sample data insertion), and **DQL** (operational reporting, multi-table `JOIN`s, and revenue aggregations).

---

## 🗂️ Entity-Relationship Diagram (ERD)

![Entity-Relationship Diagram](ERD.png)

---

## 🔗 Relational Schema

![Relational Schema](Relational%20Schema.png)

---

## 🗃️ Database Structure

| Table Name | Description | Key Constraints & Business Rules |
| :--- | :--- | :--- |
| **`Customers`** | Stores customer profile and contact information. | `Customer_ID` (PK, Identity), `Email` & `Phone` (`UNIQUE`), `City` (`DEFAULT 'Cairo'`). |
| **`Products`** | Tracks product catalog, categories, pricing, and stock levels. | `Product_ID` (PK, Identity), `Price > 0`, `Stock_Quantity >= 0`. |
| **`Orders`** | Records customer orders, timestamps, statuses, and totals. | `Order_ID` (PK, Identity), `Customer_ID` (FK), `Order_Status` (`CHECK` enum), `Total_Amount >= 0`. |
| **`Order_Items`** | Junction table resolving the many-to-many relationship between orders and products. | `Order_item_ID` (PK, Identity), `Order_ID` (FK), `Product_ID` (FK), `Quantity > 0`, `Unit_Price > 0`. |
| **`Payments`** | Logs payment methods, paid amounts, and transaction statuses per order. | `Payment_ID` (PK, Identity), `Order_ID` (FK), `Payment_Method` & `Payment_Status` (`CHECK` enums), `Amount_Paid >= 0`. |

---

## 📊 Key Analytical & Operational Queries

The [`Ecommerce.sql`](Ecommerce.sql) script includes 7 ready-to-run T-SQL queries:
1. **Customer Directory:** Retrieves all registered customers sorted by registration date.
2. **Inventory & Low-Stock Alerts:** Flags products with stock below 10 units using `CASE` logic.
3. **Order Summary:** Joins `Orders` and `Customers` to display order statuses and customer locations.
4. **Order Line-Item Breakdown:** Multi-table `INNER JOIN` across `Order_Items`, `Orders`, `Customers`, and `Products` calculating item subtotals.
5. **Payment Tracking:** Uses `LEFT JOIN` to monitor paid, pending, and refunded orders.
6. **Customer Lifetime Value (CLV):** Aggregates total orders and total spending per customer using `GROUP BY` and `ISNULL`.
7. **Revenue by Payment Method:** Calculates collected revenue (`Paid`) segmented by payment method.

---

## 🚀 How to Run

1. Open **SQL Server Management Studio (SSMS)** and connect to your local SQL Server instance.
2. Open the **`Ecommerce.sql`** file.
3. Execute `CREATE DATABASE ECommerce_DB;` first, then run the remaining script to create the tables, insert sample records, and execute the analytical queries.

---

## 🛠️ Tools & Technologies
- **Database Engine:** Microsoft SQL Server
- **IDE:** SQL Server Management Studio (SSMS)
- **Schema Design:** dbdiagram.io (DBML)
