# 🧾 Order Management SQL Project

## 📘 Overview

This project is a **SQL-based Order Management System** simulation built with PostgreSQL syntax. It creates and manipulates an `Orders` table containing sample e-commerce data. The script helps practice SQL queries ranging from simple selections to advanced analytical functions.

## 🗂️ Table Structure

The database contains a single table:

### `Orders`

| Column        | Data Type     | Description                        |
| ------------- | ------------- | ---------------------------------- |
| OrderID       | INT           | Primary Key, Unique Order ID       |
| CustomerName  | VARCHAR(50)   | Name of the customer               |
| Product       | VARCHAR(50)   | Product name                       |
| Quantity      | INT           | Quantity of the product ordered    |
| Price         | DECIMAL(10,2) | Unit price of the product          |
| OrderDate     | DATE          | Date the order was placed          |

## 🧪 SQL Operations Included

This project includes 30+ SQL operations grouped into categories:

### 📊 Aggregation & Grouping
- Total revenue per product
- Average quantity per customer
- Daily revenue calculation
- Order count per month

### 🔍 Data Analysis
- Unique customers
- Most frequently ordered products
- Orders in last 7 days
- Orders placed on weekends

### 🧠 String Functions
- Lowercase product names
- Character count in customer names
- Extracting first names
- Concatenating order info

### 🗓️ Date Functions
- Day of week from order date
- Days since last order
- Monthly order stats

### 🧾 Conditional Logic
- Classify bulk vs single orders
- Handle NULL values with `COALESCE` and `NULLIF`
- Revenue per unit handling zero-division

### 📈 Window Functions
- Row numbers for orders per customer
- Ranking products by revenue
- Running total of revenue
- LAG & LEAD operations

## 💻 How to Use

1. Open your PostgreSQL-compatible SQL editor.
2. Run the full script: [`Order_Management.sql`](https://github.com/deepakp2410/Order-Management-SQL-Project/blob/main/Order_Management.sql)
3. Examine outputs of each query block to understand different SQL operations.

## 📝 Example Queries

```sql
-- Find Total Revenue
SELECT SUM(Price * Quantity) AS TotalRevenue FROM Orders;

-- Show Order Count Per Month
SELECT TO_CHAR(OrderDate, 'Month') AS Order_Month, COUNT(*) AS Order_Count
FROM Orders
GROUP BY Order_Month;

-- Use Window Function for Row Number
SELECT *, ROW_NUMBER() OVER (PARTITION BY CustomerName ORDER BY OrderDate) AS Row_Num
FROM Orders;
```

## 🔮 Future Improvements

- Add more complex JOIN operations.
- Introduce a `Products` and `Customers` table for normalization.
- Extend with stored procedures or views for reporting.

## 📌 Note

This project is designed for learning SQL, especially **aggregate functions**, **string/date manipulations**, and **window functions** in PostgreSQL.

## 👨‍💻 Author

Made with 💡 by **Deepak**

## 📜 License

This project is open-source under the MIT License.

---

✅ **Check my [LinkedIn](https://www.linkedin.com/in/deepakpatil-23772b252/)** for more projects and visuals.  
📷 **Screenshots and result previews are available on my LinkedIn profile.**
