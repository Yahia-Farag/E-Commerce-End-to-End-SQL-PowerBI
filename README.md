# 🛒 E-Commerce End-to-End Data Analytics Project (SQL Server & Power BI)

An end-to-end data analytics solution covering **relational database design**, **SQL Server implementation**, **analytical SQL queries & views**, **Star Schema data modeling**, **DAX calculations**, and an **interactive 2-page Power BI dashboard**.

🔗 **Live Interactive Dashboard:** [View Power BI Dashboard](https://app.powerbi.com/view?r=eyJrIjoiZjYyZTVhZGUtZWU5ZC00MzYyLWE3MzEtMWRjOGM2MmI2NGFmIiwidCI6IjJiYjZlNWJjLWMxMDktNDdmYi05NDMzLWMxYzZmNGZhMzNmZiIsImMiOjl9)

---

## 📌 Project Overview & Workflow

This project demonstrates the full data analytics lifecycle for an E-Commerce platform:
1. **Database Design & SQL Server:** Designed a normalized 5-table relational schema (`Customers`, `Products`, `Orders`, `Order_Items`, `Payments`) with proper constraints and relationships.
2. **SQL Queries & Data Preparation (Views):** Wrote analytical SQL queries (using Joins, Aggregations, `CASE WHEN`, and CTEs) to answer key business questions, and created two clean analytical views (`vw_Sales_Details` and `vw_Order_Payments`) to calculate line-item revenue, total cost, and net profit.
3. **Data Modeling (Power BI):** Built a clean Star Schema connecting `Dim_Date` and `vw_Order_Payments` to `vw_Sales_Details`.
4. **DAX & Visualization:** Developed dynamic KPIs (including MoM Revenue Growth %, Profit Margin %, and Refund Rate %) across a 2-page executive dashboard.

---

## 🗄️ 1. Database Design (Relational Schema)

![Relational Schema](Documentation/Relational_Schema.png)

- **5 Normalized Tables:** `Customers`, `Products`, `Orders`, `Order_Items`, `Payments`
- **Key Features:** Primary/Foreign Key constraints, data integrity rules, and structured relationships (`1:M`).

---

## 💻 2. SQL Queries & Business Analysis

The repository includes an analytical `.sql` file answering key business questions using **SQL Server (T-SQL)**:
- **Sales Channels:** Total revenue and order count by channel (excluding cancelled orders).
- **City Performance:** Total customers and revenue by city for completed/paid orders.
- **Top 5 Products:** Best-selling products by quantity with net revenue (after discount), costs, and net profit.
- **Payment Methods:** Transaction count, total amount paid, and failed/refunded rate (`%`) using `CASE WHEN`.
- **Repeat Customers:** Customers who placed more than 3 non-cancelled orders.
- **VIP Customers (CTE):** High-value customers with total spending above 10,000.
- **Top Revenue Products (CTE):** Products generating net revenue above 5,000.
- **Above-Average Cities (CTE):** Cities outperforming the overall average city revenue.

---

## ⚙️ 3. SQL Analytical Views

To streamline reporting in Power BI, two SQL views were created to handle joins, date casting, and financial calculations at the database layer:

### `vw_Sales_Details`
Calculates `Gross_Revenue`, `Net_Revenue`, `Total_Cost`, and `Net_Profit` per order item joined with product and customer attributes.
![SQL View Sales Details](Documentation/View_1.png)

### `vw_Order_Payments`
Tracks order status, shipping costs, payment methods, amounts paid, and payment status.
![SQL View Order Payments](Documentation/View_2.png)

---

## 🧩 4. Power BI Data Model (Star Schema)

![Data Model](Documentation/Data%20Model.png)

- **One-to-Many (`1:*`)** relationships from `Dim_Date` and `vw_Order_Payments` to `vw_Sales_Details`.
- Clean separation of time intelligence (`Dim_Date`), payment transactions, and sales details.

---

## 📊 5. Interactive Power BI Dashboard

### Page 1: Executive Summary
High-level performance tracking featuring **Total Revenue ($574.98K)**, **MoM Growth (+12.68%)**, **Net Profit ($199.4K)**, **Total Orders (120)**, **AOV ($4.79K)**, monthly trends, top cities, sales channels, and top 8 products by revenue.
![Executive Summary Dashboard](Dashboard/Dashboard_1.png)

### Page 2: Products & Payments Analysis
Deep dive into profitability and payment behavior featuring **Profit Margin (34.68%)**, **Refund Rate (20%)**, **Total Cost ($375.58K)**, net profit by category, completed payment methods distribution, top 5 products by profit margin %, and profit vs. cost across sub-categories.
![Products and Payments Analysis Dashboard](Dashboard/Dashboard_2.png)

---

## 💡 Key Business Insights

- **Top Revenue Channel:** The **Mobile App** drives the highest revenue (**$200K**), outperforming Instagram (**$136K**), Website (**$125K**), and Facebook (**$114K**).
- **Geographic Performance:** **Alexandria** leads in revenue (**$197K**), followed by **Cairo** (**$161K**), **Mansoura** (**$139K**), and **Giza** (**$78K**).
- **Digital Payment Dominance:** Over **81%** of successfully paid amounts come from digital methods (**Wallet: 45.12%** and **Credit Card: 36.83%**), while **Cash** accounts for **18.05%**.
- **Revenue vs. Margin Paradox:** High-ticket items like the **24-inch IPS Monitor** drive the most revenue (**$150.55K**), while smaller accessories like **Smart Watch Strap (62.80%)**, **Leather Wallet (58.81%)**, and **Ceramic Coffee Mug (57.50%)** generate the highest profit margins.
- **Refunds Alert:** The overall **Refund Rate is 20%** (30 refunded orders), highlighting an area for operational review.

---

## 🚀 Business Recommendations

1. **Invest in the Mobile App:** Prioritize push notifications, loyalty perks, and app-exclusive bundles to capitalize on the top-performing channel.
2. **Promote High-Margin Cross-Sells:** Bundle high-margin accessories (e.g., Smart Watch Straps, Leather Wallets) with high-revenue Electronics and Fashion purchases to boost overall net profit.
3. **Streamline Digital Checkout:** Offer incentives for **Wallet** and **Credit Card** payments to minimize cash-handling friction and lower cancellation/refund rates.
4. **Investigate Refund Drivers:** Audit the 30 refunded orders to identify whether returns are concentrated in specific product categories, shipping cities, or payment methods.

---

## 🛠️ Tools & Technologies

- **Database & ETL:** Microsoft SQL Server (SSMS), T-SQL (DDL, DML, DQL, CTEs, Views)
- **Data Modeling & BI:** Microsoft Power BI, Power Query, Star Schema, DAX
- **Documentation & Design:** dbdiagram.io, GitHub

---

## 👤 Author

**Yahia Farag** — Data Analyst (SQL | Power BI | Excel)
