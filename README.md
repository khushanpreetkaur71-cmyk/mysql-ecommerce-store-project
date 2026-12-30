# E-Commerce Store Database & Sales Analysis (MySQL)

## 📌 Project Overview
An end-to-end relational database and sales analytics project built in **MySQL**. This project models a retail e-commerce store's customers, product catalog, and order transactions—demonstrating normalized schema design, referential integrity, and business-focused SQL querying to uncover revenue trends and customer insights.

---

## 🗂️ Database Architecture & ER Diagram
The `simple_store` database is structured into **3 normalized tables** connected via Primary and Foreign Keys:

| Table Name | Description | Key Columns |
| :--- | :--- | :--- |
| **`customers`** | Stores registered customer profiles and locations | `customer_id` (PK), `name`, `city` |
| **`products`** | Stores product details, categories, and unit pricing | `product_id` (PK), `product_name`, `category`, `price` |
| **`orders`** | Records purchase transactions linking customers to products | `order_id` (PK), `customer_id` (FK), `product_id` (FK), `quantity`, `order_date` |

![Entity-Relationship Diagram](ecommerce.png)


---

## 🛠️ SQL Skills & Concepts Demonstrated
* **Schema & Integrity (DDL):** `CREATE DATABASE`, `CREATE TABLE`, `PRIMARY KEY`, `FOREIGN KEY`, `AUTO_INCREMENT`, `NOT NULL`
* **Data Population (DML):** `INSERT INTO`
* **Filtering & Sorting:** `SELECT`, `WHERE`, `BETWEEN`, `ORDER BY`
* **Relational Joins:** 2-table and 3-table `INNER JOIN` operations using table aliases
* **Aggregations & Grouping:** `GROUP BY`, `HAVING`, `COUNT()`, `SUM()`, `AVG()`, `MAX()`

---

## 📊 Key Business Questions Answered
Through **14+ analytical SQL queries**, this project evaluates:
1. **Customer Spending & Retention:** Identifying top-spending customers and tracking order frequency per buyer.
2. **Revenue Breakdown:** Calculating total sales revenue across product categories and customer cities.
3. **Product Performance:** Ranking best-selling items by total units sold and comparing average category prices.
4. **Transaction Tracking:** Filtering orders by date ranges and identifying the highest single-order value.

---

## 🚀 How to Run This Project
1. Clone or download this repository to your local machine.
2. Open **MySQL Workbench** and connect to your local MySQL server.
3. Open `ecommerce_project.sql` and execute the script to build the database, load sample data, and view the query results.
