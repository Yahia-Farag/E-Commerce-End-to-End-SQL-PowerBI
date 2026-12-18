USE ECommerce_AE_DB;

-- 1. Total revenue and number of orders for each sales channel (excluding cancelled orders)
SELECT 
	Sales_Channel,
	SUM(Total_Amount) AS Total_Amount,
	COUNT(*) AS No_of_Orders
FROM Orders
WHERE Order_Status <> 'Cancelled'
GROUP BY Sales_Channel
ORDER BY Total_Amount DESC;


-- 2. Total customers and revenue by city for completed or paid orders only
SELECT
	c.City,
	COUNT(DISTINCT Full_Name) AS Total_Customers,
	SUM(o.Total_Amount) AS Total_Revenue
FROM Customers c INNER JOIN Orders o
ON c.Customer_ID = o.Customer_ID INNER JOIN Payments p
ON o.Order_ID = p.Order_ID
WHERE p.Payment_Status = 'Completed' OR p.Payment_Status = 'Paid'
GROUP BY c.City
ORDER BY Total_Revenue DESC;


-- 3. Top 5 best-selling products by quantity, with revenue after discount, cost, and net profit
SELECT TOP 5
	p.Product_Name,
	SUM(oi.Quantity) AS Total_Qty,
	SUM((oi.Quantity * oi.Unit_Price) - oi.Discount_Amount) AS Total_Revenue_AfterDisc,
	SUM(p.Cost_Price * oi.Quantity) AS Total_Costs,
	(SUM((oi.Quantity * oi.Unit_Price) - oi.Discount_Amount) - SUM(p.Cost_Price * oi.Quantity)) AS Net_Profit
FROM Products p INNER JOIN Order_Items oi
ON p.Product_ID = oi.Product_ID INNER JOIN Orders o
ON oi.Order_ID = o.Order_ID
WHERE o.Order_Status <> 'Cancelled'
GROUP BY p.Product_Name
ORDER BY Total_Qty DESC;


-- 4. Payment methods summary: transaction count, total paid, and failed/refunded rate (%)
SELECT 
	Payment_Method,
	COUNT(*) AS Count_Trans,
	SUM(Amount_Paid) AS Total_Paid,
	SUM(CASE WHEN Payment_Status IN ('Failed', 'Refunded') THEN 1 ELSE 0 END) AS Failed_Or_Refunded_Count,
    CAST(
        SUM(CASE WHEN Payment_Status IN ('Failed', 'Refunded') THEN 1 ELSE 0 END) * 100.0 / COUNT(*) 
        AS DECIMAL(5,2)
    ) AS Fail_Refund_Pct
FROM Payments
GROUP BY Payment_Method
ORDER BY Total_Paid DESC;


-- 5. Repeat customers who placed more than 3 non-cancelled orders
SELECT 
	c.Customer_ID,
	c.Full_Name,
	c.Email,
	COUNT(o.Order_ID) AS Total_Orders,
	SUM(o.Total_Amount) AS Total_Revenue,
	MAX(o.Order_Date) AS Latest_Order
FROM Customers c INNER JOIN Orders o
ON c.Customer_ID = o.Customer_ID
WHERE o.Order_Status <> 'Cancelled'
GROUP BY c.Full_Name,
		 c.Email,
		 c.Customer_ID
HAVING COUNT(o.Order_ID) > 3;


-- 6. VIP customers with total spending above 10,000
WITH VIP_CUSTOMER AS (
SELECT 
	c.Customer_ID,
	Full_Name,
	SUM(o.Total_Amount) AS Total_Revenue
FROM Customers c INNER JOIN Orders o
ON c.Customer_ID = o.Customer_ID
WHERE o.Order_Status <> 'Cancelled'
GROUP BY 
	c.Customer_ID,
	Full_Name
) 
SELECT * FROM VIP_CUSTOMER
WHERE Total_Revenue > 10000
ORDER BY Total_Revenue DESC;


-- 7. Top products with net revenue above 5,000
WITH PRODUCTS_REV AS (
SELECT 
	p.Product_Name,
	p.Category,
	SUM((oi.Quantity * oi.Unit_Price) - oi.Discount_Amount) AS Net_Revenue
FROM Products p INNER JOIN Order_Items oi  
ON p.Product_ID = oi.Product_ID 
INNER JOIN Orders o
ON oi.Order_ID = o.Order_ID 
WHERE o.Order_Status <> 'Cancelled'
GROUP BY 
		p.Product_Name,	
		p.Category
)
SELECT * FROM PRODUCTS_REV
WHERE Net_Revenue > 5000
ORDER BY Net_Revenue DESC;


-- 8. Cities performing above the overall average city revenue
WITH CitySales AS (
    SELECT 
        c.City,
        SUM(o.Total_Amount) AS Total_Revenue,
        AVG(o.Total_Amount) AS Avg_Order_Value
    FROM Customers c
    INNER JOIN Orders o ON c.Customer_ID = o.Customer_ID
    WHERE o.Order_Status <> 'Cancelled'
    GROUP BY c.City
)
SELECT 
    City,
    Total_Revenue,
    Avg_Order_Value,
    (SELECT AVG(Total_Revenue) FROM CitySales) AS Overall_City_Avg
FROM CitySales
WHERE Total_Revenue > (SELECT AVG(Total_Revenue) FROM CitySales)
ORDER BY Total_Revenue DESC;


-- 9. View combining sales, order, customer, and product details with profit calculations for Power BI
CREATE VIEW vw_Sales_Details AS
SELECT
    oi.Order_item_ID,o.Order_ID,
    CAST(o.Order_Date AS DATE) AS Order_Date, o.Order_Status,
    o.Sales_Channel,c.Customer_ID,
    c.Full_Name AS Customer_Name, c.City,
    c.Gender,p.Product_ID,
    p.Product_Name,p.Category,
    p.Sub_Category,oi.Quantity,
    oi.Unit_Price,oi.Discount_Amount,
    (oi.Quantity * oi.Unit_Price) AS Gross_Revenue,
    ((oi.Quantity * oi.Unit_Price) - oi.Discount_Amount) AS Net_Revenue,
    (p.Cost_Price * oi.Quantity) AS Total_Cost,
    (((oi.Quantity * oi.Unit_Price) - oi.Discount_Amount) - (p.Cost_Price * oi.Quantity)) AS Net_Profit
FROM dbo.Order_Items oi
INNER JOIN dbo.Orders o    ON oi.Order_ID = o.Order_ID
INNER JOIN dbo.Products p  ON oi.Product_ID = p.Product_ID
INNER JOIN dbo.Customers c ON o.Customer_ID = c.Customer_ID;


-- 10. View combining orders and payment details for Power BI
CREATE VIEW vw_Order_Payments AS
SELECT
    o.Order_ID, o.Customer_ID,
    CAST(o.Order_Date AS DATE) AS Order_Date, o.Order_Status,
    o.Sales_Channel, o.Shipping_Cost,
    o.Total_Amount, p.Payment_ID,
    CAST(p.Payment_Date AS DATE) AS Payment_Date, p.Payment_Method,
    p.Amount_Paid, p.Payment_Status
FROM dbo.Orders o
INNER JOIN dbo.Payments p ON o.Order_ID = p.Order_ID;