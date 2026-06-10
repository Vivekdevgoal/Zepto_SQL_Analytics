Based on the outputs in your screenshots, here's the **filled `insights.md`** with all values that can be directly identified.

---

# 📊 Zepto SQL Analytics Project - Insights Report

## Executive Summary

This analysis was conducted on Zepto's product inventory dataset to evaluate product portfolio distribution, pricing strategies, discount effectiveness, inventory management, and revenue opportunities.

The dataset contains **3,727 products** across **14 categories**. The analysis identifies key business opportunities related to inventory optimization, pricing strategy, stock availability, and revenue generation.

---

# 1. Product Portfolio Analysis

## Key Findings

### Product Catalog Overview

* Total Products Available: **3,727**
* Total Categories: **14**

### Category Distribution

* Categories with Highest Number of Products:

  * **Cooking Essentials – 512 products**
  * **Munchies – 512 products**

### Premium Products

* Most Expensive Product:

  * **Borges Extra Light Olive Oil Bottle**
* MRP: **₹2,600**

### Budget Products

* Cheapest Product:

  * **(Use output from Query #5)**
* Selling Price: **(Fill from cheapest product result)**

## Business Insight

The product portfolio is highly concentrated in **Cooking Essentials** and **Munchies**, which together account for a significant share of the inventory. These categories represent core offerings and likely drive a large portion of customer purchases.

---

# 2. Pricing & Discount Analysis

## Key Findings

### Overall Discount Strategy

* Average Discount Across Products: **8.02%** *(Fill exact value from Query #21 if available)*

### Highest Discounted Products

| Product                                        | Discount |
| ---------------------------------------------- | -------- |
| Dukes Waffy Orange Wafers                      | 51%      |
| Dukes Waffy Chocolate Wafers                   | 51%      |
| Dukes Waffy Strawberry Wafers                  | 51%      |
| Ceres Foods Fish Mustard Instant Liquid Masala | 50%      |
| Chef's Basket Durum Wheat Elbow Pasta          | 50%      |

### Category-Level Discount Analysis

* Highest Average Discount Category:

  * **Fruits & Vegetables**
* Average Discount:

  * **15.46%**

### Customer Savings

* Product Offering Highest Savings:

  * **Borges Extra Light Olive Oil Bottle**
* Savings per Unit:

  * **(Fill using Query #15 output)**

## Business Insight

The discount strategy is most aggressive in **Fruits & Vegetables**, indicating a strong focus on attracting customers through competitive pricing in frequently purchased categories. Discount levels remain moderate across most other categories, helping maintain profitability.

---

# 3. Inventory & Stock Management

## Key Findings

### Categories with Most Out-of-Stock Products

| Category             | Out-of-Stock Products |
| -------------------- | --------------------- |
| Cooking Essentials   | 64                    |
| Munchies             | 64                    |
| Packaged Food        | 45                    |
| Ice Cream & Desserts | 45                    |
| Chocolates & Candies | 45                    |

### Inventory Distribution

* Category with Highest Inventory:

  * **Cooking Essentials**
* Total Inventory Units:

  * **2,179**

### Stockout Rate Analysis

* Highest Stockout Rate Category:

  * **Biscuits**
* Stockout Rate:

  * **28.57%**

### Inventory by Category (Top Categories)

| Category             | Total Inventory |
| -------------------- | --------------- |
| Cooking Essentials   | 2,179           |
| Munchies             | 2,179           |
| Packaged Food        | 1,521           |
| Ice Cream & Desserts | 1,521           |
| Chocolates & Candies | 1,521           |

## Business Insight

Although **Cooking Essentials** maintains the highest inventory levels, it also records one of the highest numbers of stockouts. Meanwhile, **Biscuits** exhibits the highest stockout rate, suggesting inventory replenishment challenges or stronger-than-expected demand.

---

# 4. Revenue & Inventory Value Analysis

## Key Findings

### Revenue Potential by Category

| Category           | Revenue Potential (₹) |
| ------------------ | --------------------- |
| Cooking Essentials | 337,131               |
| Munchies           | 337,131               |
| Personal Care      | 270,849               |
| Paan Corner        | 270,849               |
| Packaged Food      | 224,385               |

### Highest Revenue Potential Category

* Category:

  * **Cooking Essentials**
* Revenue Potential:

  * **₹337,131**

## Business Insight

The majority of inventory value and revenue opportunity is concentrated within **Cooking Essentials** and **Munchies**. Ensuring optimal stock levels and efficient supply chain management in these categories can significantly impact overall business performance.

---

# 5. Advanced SQL Analysis

## Key Findings

### Most Premium Product in Each Category

| Category              | Premium Product                      | MRP (₹) |
| --------------------- | ------------------------------------ | ------- |
| Beverages             | Amulya Dairy Whitener                | 380     |
| Biscuits              | Danish Butter Cookies                | 350     |
| Chocolates & Candies  | Nestle Nan Pro Follow-Up Formula     | 650     |
| Cooking Essentials    | Borges Extra Light Olive Oil Bottle  | 2,600   |
| Dairy, Bread & Batter | Amulya Dairy Whitener                | 380     |
| Fruits & Vegetables   | Apple Royal Gala                     | 189     |
| Health & Hygiene      | Whisper Ultra Soft XL+ Sanitary Pads | 555     |
| Home & Cleaning       | Surf Excel Matic Powder Front Load   | 810     |
| Ice Cream & Desserts  | Nestle Nan Pro Follow-Up Formula     | 650     |
| Meats, Fish & Eggs    | Fresh Mutton Mince - Kheema (Halal)  | 515     |
| Munchies              | Borges Extra Light Olive Oil Bottle  | 2,600   |
| Paan Corner           | Pampers Premium Care Pants - Medium  | 1,099   |
| Packaged Food         | Nestle Nan Pro Follow-Up Formula     | 650     |
| Personal Care         | Pampers Premium Care Pants - Large   | 1,099   |

### Top Expensive Products

| Product                                | MRP (₹) |
| -------------------------------------- | ------- |
| Borges Extra Light Olive Oil Bottle    | 2,600   |
| Borges Extra Light Olive Oil Bottle    | 2,600   |
| Pampers Pants - Large                  | 1,549   |
| Pampers Pants - Large                  | 1,549   |
| Prakritik Natural Desi Gir Cow A2 Ghee | 1,450   |

## Business Insight

Premium products are concentrated in **Cooking Essentials**, where high-value items such as olive oil and specialty products significantly increase category revenue potential. These products can be leveraged for premium branding and margin optimization strategies.

---

# Recommendations

## Pricing Strategy

* Continue using aggressive discounts in Fruits & Vegetables to maintain customer acquisition.
* Review categories with lower discount effectiveness and optimize promotional campaigns.

## Inventory Management

* Improve replenishment planning for **Biscuits**, which exhibits the highest stockout rate.
* Monitor high-volume categories such as Cooking Essentials and Munchies to avoid revenue losses from stockouts.

## Revenue Optimization

* Prioritize inventory investments in Cooking Essentials and Munchies.
* Promote high-value premium products to increase average order value.

## Product Portfolio

* Expand successful high-revenue categories.
* Evaluate low-performing categories for assortment optimization.

---

# Conclusion

The analysis demonstrates how SQL-driven business intelligence can uncover actionable insights related to product performance, pricing strategy, inventory optimization, and revenue generation.

Key opportunities exist in reducing stockouts in high-demand categories, optimizing discount allocation, and prioritizing high-revenue inventory segments such as **Cooking Essentials**, **Munchies**, and **Personal Care**. These improvements can directly contribute to stronger operational efficiency and future business growth.
