# 🛒 Zepto Product Analytics using SQL

## 📖 Overview

This project analyzes Zepto's product inventory dataset using SQL to uncover insights related to pricing strategies, discounts, inventory management, stock availability, and revenue opportunities.

The project demonstrates a complete SQL analytics workflow, including data cleaning, exploratory analysis, and advanced SQL techniques such as CTEs and Window Functions to generate actionable business insights.

---

## 🎯 Business Problem

Zepto manages thousands of products across multiple categories. Understanding pricing patterns, discount effectiveness, stock availability, and revenue potential is critical for:

* Optimizing inventory management
* Reducing stockouts
* Improving pricing strategies
* Identifying high-value product categories
* Maximizing revenue opportunities

---

## 🗂 Dataset Information

| Attribute              | Description                  |
| ---------------------- | ---------------------------- |
| sku_id                 | Unique Product ID            |
| Category               | Product Category             |
| name                   | Product Name                 |
| mrp                    | Maximum Retail Price         |
| discountPercent        | Discount Percentage          |
| availableQuantity      | Available Inventory          |
| discountedSellingPrice | Selling Price After Discount |
| weightInGms            | Product Weight               |
| outOfStock             | Stock Status                 |
| quantity               | Product Quantity             |

### Dataset Summary

* **Total Products:** 3,727
* **Total Categories:** 14

---

## 🛠 Tools Used

* MySQL
* MySQL Workbench
* SQL
* Git & GitHub

---

## 🔄 Project Workflow

### 1. Database Creation

* Created database and table schema
* Imported product inventory dataset

### 2. Data Cleaning

* Checked for missing values
* Identified duplicate records
* Removed invalid price records
* Standardized category values
* Converted stock status into numeric format

### 3. Exploratory Data Analysis

Performed analysis on:

* Product Portfolio
* Pricing Strategy
* Discount Analysis
* Inventory Management
* Revenue Potential
* Stock Availability

### 4. Advanced SQL Analysis

Implemented:

* Common Table Expressions (CTEs)
* Window Functions
* Ranking Functions
* Aggregate Functions
* CASE Statements

---

## 📊 Analysis Performed

### Product Analysis

* Total Products & Categories
* Category Distribution
* Most Expensive Products
* Cheapest Products

### Discount Analysis

* Average Discount Across Products
* Highest Discounted Products
* Category-wise Discount Comparison

### Inventory Analysis

* Inventory Distribution by Category
* Out-of-Stock Analysis
* Stockout Rate Analysis

### Revenue Analysis

* Revenue Potential by Product
* Revenue Potential by Category
* Inventory Value Analysis

### Advanced SQL

* Product Ranking Within Categories
* Most Premium Product per Category
* Category-Level Revenue Ranking

---

## 📈 Key Insights

### Product Portfolio

* Dataset contains **3,727 products** across **14 categories**.
* **Cooking Essentials** and **Munchies** have the highest product count with **512 products each**.
* The most expensive product identified is **Borges Extra Light Olive Oil Bottle** with an MRP of **₹2,600**.

### Pricing & Discounts

* **Fruits & Vegetables** offers the highest average discount (**15.46%**).
* Highest product discount observed: **51%**.
* Multiple products from the Dukes Waffy range received the maximum discount.

### Inventory Management

* **Cooking Essentials** and **Munchies** maintain the largest inventory levels (**2,179 units each**).
* **Biscuits** recorded the highest stockout rate (**28.57%**).
* Cooking Essentials and Munchies also recorded the highest number of out-of-stock products (**64 each**).

### Revenue Potential

Top revenue-generating categories:

| Category           | Revenue Potential |
| ------------------ | ----------------: |
| Cooking Essentials |          ₹337,131 |
| Munchies           |          ₹337,131 |
| Personal Care      |          ₹270,849 |
| Paan Corner        |          ₹270,849 |
| Packaged Food      |          ₹224,385 |

### Premium Product Analysis

Premium products identified across categories include:

* Borges Extra Light Olive Oil Bottle
* Pampers Premium Care Pants
* Nestle Nan Pro Follow-Up Formula
* Surf Excel Matic Powder Front Load

These products represent category leaders in pricing and revenue contribution.

---

## 📁 Project Structure

```text
Zepto-SQL-Analytics-Project/

├── Dataset/
│   └── zepto.csv
│
├── SQL Scripts/
│   ├── 01_database_setup.sql
│   ├── 02_data_cleaning.sql
│   ├── 03_exploratory_analysis.sql
│   ├── 04_business_analysis.sql
│
├── Results/
│   ├── insights.md
│   └── screenshots/
│
└── README.md
```

---

## 🚀 SQL Skills Demonstrated

* Data Cleaning
* Data Validation
* Aggregate Functions
* GROUP BY & HAVING
* CASE Statements
* Common Table Expressions (CTEs)
* Window Functions
* Ranking Functions
* Business Analytics
* Inventory Analysis
* Revenue Analysis

---

## 📌 Business Recommendations

### Inventory Management

* Improve replenishment planning for categories with high stockout rates.
* Closely monitor inventory levels in Biscuits and Dairy-related categories.

### Pricing Strategy

* Continue targeted discounting in Fruits & Vegetables where customer acquisition is critical.
* Evaluate profitability of heavily discounted products.

### Revenue Optimization

* Prioritize inventory investments in Cooking Essentials and Munchies.
* Promote premium products that contribute significantly to category revenue.

---

## 📝 Conclusion

This project demonstrates how SQL can transform raw inventory data into meaningful business intelligence. Through data cleaning, exploratory analysis, and advanced SQL techniques, valuable insights were uncovered regarding product distribution, discount strategies, stock availability, and revenue opportunities.

The findings can help improve inventory planning, reduce stockouts, optimize pricing decisions, and support future business growth.
