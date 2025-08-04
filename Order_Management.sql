DROP TABLE IF EXISTS Orders

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    Product VARCHAR(50),
    Quantity INT,
    Price DECIMAL(10,2),
    OrderDate DATE
);

SELECT * FROM Orders;

INSERT INTO Orders (OrderID, CustomerName, Product, Quantity, Price, OrderDate) VALUES
(1,  'Aman Sharma',    'Laptop',       2, 55000.00, '2024-11-25'),
(2,  'Riya Mehta',     'Tablet',       1, 30000.00, '2024-11-27'),
(3,  'Karan Patel',    'Laptop',       1, 55000.00, '2024-12-01'),
(4,  'Sneha Kapoor',   'Smartphone',   3, 20000.00, '2024-12-02'),
(5,  'Riya Mehta',     'Tablet',       2, 30000.00, '2024-12-03'),
(6,  'Aman Sharma',    'Smartwatch',   1, 12000.00, '2024-12-04'),
(7,  'Karan Patel',    'Laptop',       2, 55000.00, '2024-12-06'),
(8,  'Sneha Kapoor',   'Smartphone',   1, 20000.00, '2024-12-08'),
(9,  'Vikram Desai',   'Smartwatch',   1, 12000.00, '2024-12-09'),
(10, 'Karan Patel',    'Tablet',       2, 30000.00, '2024-12-11'),
(11, 'Riya Mehta',     'Smartphone',   1, 20000.00, '2024-12-13'),
(12, 'Aman Sharma',    'Laptop',       1, 55000.00, '2024-12-15'),
(13, 'Sneha Kapoor',   'Tablet',       1, 30000.00, '2024-12-16'),
(14, 'Vikram Desai',   'Laptop',       2, 55000.00, '2024-12-18'),
(15, 'Karan Patel',    'Smartphone',   3, 20000.00, '2024-12-20');

SELECT * FROM Orders;

-- Q1. Find total revenue per product.
-- total revenue = price * quantity
SELECT SUM (Price * Quantity) AS TotalRevenue
FROM Orders;

-- Q2. Show average quantity ordered per customer.
SELECT AVG (Quantity) AS Avg_Order    
FROM Orders;   

-- Q3. Count how many times each product was ordered.
SELECT COUNT (*) AS Orderedtimes
FROM Orders;

-- Q4. Get the max and min price for each product.
SELECT MAX (Price) AS MaxPrice,
	MIN (Price) AS MinPrice
FROM Orders;

-- Q5. Total revenue per day
SELECT OrderDate, SUM(Quantity * Price) AS Daily_Revenue
FROM Orders
GROUP BY OrderDate;

-- Q6. Total number of unique customers
SELECT COUNT(DISTINCT CustomerName) AS Unique_Customers
FROM Orders;

-- Q7. Product names in lowercase
SELECT Product, LOWER (Product) AS lower_case
FROM orders;

-- Q8. Number of characters in each customer name
SELECT CustomerName, LENGTH (CustomerName) AS Length_Name
FROM Orders;

-- Q9. Last 4 characters of each product name
SELECT Product, RIGHT (Product, 4) AS Last_4_character
FROM Orders;

-- Q10. Only first name from CustomerName
SELECT CustomerName, SPLIT_PART(CustomerName, ' ', 1) AS First_Name
FROM Orders;

-- Q11. Concatenate OrderID and Product
SELECT OrderID, Product,
	CONCAT('#', OrderID, '-', Product)
FROM Orders;

-- Q12. Replace 'Phone' in Product with 'Device'
SELECT Product, REPLACE(Product, 'Phone', 'Device') AS Updated_Product
FROM Orders;

-- Q13. Day of the week each order was placed
SELECT OrderID, TO_CHAR(OrderDate, 'Day') AS Day_Of_Week
FROM Orders;

-- Q14. Order month and number of orders per month
SELECT TO_CHAR(OrderDate, 'Month') AS Order_Month, COUNT(*) AS Order_Count
FROM Orders
GROUP BY Order_Month;

-- Q15. Orders placed in the last 7 days
SELECT *
FROM Orders
WHERE OrderDate >= CURRENT_DATE - INTERVAL '7 days';

-- Q16. Months passed since each order
SELECT OrderID, OrderDate, DATE_PART('month', AGE(CURRENT_DATE, OrderDate)) AS Months_Passed
FROM Orders;

-- Q17. Orders placed in the first 10 days of any month
SELECT *
FROM Orders
WHERE EXTRACT(DAY FROM OrderDate) <= 10;

-- Q18. Order date and whether it was a weekend
SELECT OrderID, OrderDate,
  CASE 
    WHEN EXTRACT(DOW FROM OrderDate) IN (0,6) THEN 'Weekend'
    ELSE 'Weekday'
  END AS Day_Type
FROM Orders;

-- Q19. 'Bulk Order' if quantity ≥ 3 else 'Single Order'
SELECT OrderID, Quantity,
  CASE 
    WHEN Quantity >= 3 THEN 'Bulk Order'
    ELSE 'Single Order'
  END AS Order_Type
FROM Orders;

-- Q20. Price / Quantity, but show 0 if quantity is 0
SELECT OrderID, 
  CASE 
    WHEN Quantity = 0 THEN 0
    ELSE Price / Quantity
  END AS Price_Per_Unit
FROM Orders;

-- Q21. Replace NULL Product with 'Unknown' using COALESCE
SELECT OrderID, COALESCE(Product, 'Unknown') AS Product_Name
FROM Orders;

-- Q22. Group prices into categories
SELECT OrderID, Price,
  CASE 
    WHEN Price < 20000 THEN 'Low'
    WHEN Price BETWEEN 20000 AND 50000 THEN 'Medium'
    ELSE 'High'
  END AS Price_Category
FROM Orders;

-- Q23. "Repeat Customer" for those with >1 order
SELECT CustomerName,
  CASE 
    WHEN COUNT(*) > 1 THEN 'Repeat Customer'
    ELSE 'One-time Customer'
  END AS Customer_Type
FROM Orders
GROUP BY CustomerName;

-- Q24. Use NULLIF to avoid division error
SELECT OrderID, 
  Quantity, 
  NULLIF(Quantity, 0) AS Safe_Quantity,
  Price / NULLIF(Quantity, 0) AS Revenue_Per_Unit
FROM Orders;

-- Q25. Row number for each order per customer
SELECT *, ROW_NUMBER() OVER (PARTITION BY CustomerName ORDER BY OrderDate) AS Row_Num
FROM Orders;

-- Q26. Rank products by revenue within each customer
SELECT *, RANK() OVER (PARTITION BY CustomerName ORDER BY Quantity * Price DESC) AS Revenue_Rank
FROM Orders;

-- Q27. Running total of revenue by customer
SELECT *, SUM(Quantity * Price) OVER (PARTITION BY CustomerName ORDER BY OrderDate) AS Running_Revenue
FROM Orders;

-- Q28. Previous price (LAG) of each product
SELECT *, LAG(Price) OVER (PARTITION BY Product ORDER BY OrderDate) AS Previous_Price
FROM Orders;

-- Q29. Next quantity (LEAD) of each customer’s order
SELECT *, LEAD(Quantity) OVER (PARTITION BY CustomerName ORDER BY OrderDate) AS Next_Quantity
FROM Orders;

-- Q30. Difference between current and previous order date per customer
SELECT *, OrderDate - LAG(OrderDate) OVER (PARTITION BY CustomerName ORDER BY OrderDate) AS Days_Since_Last
FROM Orders;
