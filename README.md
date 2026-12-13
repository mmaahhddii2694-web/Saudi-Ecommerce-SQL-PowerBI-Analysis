# 🛒 Saudi E-Commerce Data Analysis: Sales, Customers & Inventory

An end-to-end business intelligence and data analysis project exploring 10 months of e-commerce operations across **12 Saudi cities** (**500 orders**, **150 customers**, **48 products**). Built using **PostgreSQL (Supabase)** for data cleaning and querying, **Power BI** for interactive dashboards, and **PowerPoint** for presenting the findings.

---

## 📊 Power BI Dashboard

### 1. Overview
![Dashboard Overview](dashboard-overview.png)

### 2. Sales & Operations
![Dashboard Operations](dashboard-operations.png)

---

## 📌 Executive Summary

| Metric | Value | Business Context |
| :--- | :--- | :--- |
| **Completed Revenue** | **196,166.35 SAR** | Generated from **347 completed orders** (Jan–Oct), peaking in October (**26,772.25 SAR**). |
| **Overall Cancellation Rate** | **14.2%** | **71 cancelled orders** out of 500 total across all cities. |
| **VIP Revenue Share** | **58.1%** | **34 VIP customers** (22.7% of customers) generate **113,926.95 SAR**. |
| **Top Performing City** | **Riyadh (26.0% of revenue)** | Top city in all 6 product categories, with **50,943.20 SAR** in total revenue. |
| **Critical Low-Stock Items** | **7 Products** | Stock below 30 units with more than 10 completed units sold. |

---

## 💡 Strategic Recommendations (Finding → Action → Measure)

### 1. Urgent Inventory Restocking
* **Finding**: 7 products have stock under 30 units while exceeding 10 completed units sold, led by *Cotton T-shirt* (9 in stock, 26 sold), *Dumbbell Set* (9 in stock, 18 sold) and *Standing Desk* (10 in stock, 18 sold). **3 of the 7** belong to the Sports category.
* **Action**: Reorder these 7 items and replace the flat 30-unit threshold with reorder points calculated from average monthly sales.
* **Measure**: Track months of inventory coverage for the 7 items after restocking.

### 2. VIP Retention & Regular Segment Upselling
* **Finding**: 34 VIP customers generate **58.1%** of completed revenue, while 65 Regular customers contribute **38.6%** (75,680.30 SAR) and 51 New/Low-spend customers account for **3.3%** (6,559.10 SAR).
* **Action**: Launch a loyalty program for VIP customers, and introduce product bundles for Regular customers to raise average order value.
* **Measure**: Monitor monthly VIP retention and the average order value of the Regular segment.

### 3. Resolving Cancellation Bottlenecks
* **Finding**: The overall cancellation rate is 14.2%, but **Madinah** reaches **24.4%** (10 of 41 orders), followed by Taif (21.7%), Abha (21.1%) and Al Ahsa (20.0%).
* **Action**: Audit delivery and fulfillment in **Madinah** first (the largest sample among the four), then monitor Taif, Abha and Al Ahsa, where small order counts make the rates less stable.
* **Measure**: Track Madinah's monthly cancellation rate against the 14.2% overall average.

---

## 🗄️ Dataset

| Table | Contents |
| :--- | :--- |
| `customers` | 150 customers: name, city, optional email |
| `products` | 48 products in 6 categories: price and stock quantity |
| `orders` | 500 orders: date and status (`completed`, `cancelled`, `pending`, `returned`) |
| `order_items` | 1,041 order lines: quantity and the unit price charged |
| `raw_signups` | 30 raw signup rows with missing cities and duplicate emails (data-cleaning practice) |

The data itself is not included in this repository.

---

## ⚠️ Limitations

* Ten months of one year, so seasonality cannot be assessed.
* Discount is measured against the product's current list price, because the schema does not store the price at order time.
* `stock_quantity` is one number per product, not per city, so city-level stock allocation cannot be derived.
* Several cities have small order counts (19 to 30), so their cancellation rates are less stable.

---

## 📂 Project Files

* [`ecommerce_analysis.sql`](ecommerce_analysis.sql): 16 PostgreSQL queries with bilingual (Arabic/English) documentation and results, including data cleaning (`raw_signups`), CTEs and window functions.
* [`presentation.pdf`](presentation.pdf) — Executive presentation deck summarizing findings, dashboard visuals, and recommendations ([View Full Slides Online via Google Drive](https://drive.google.com/file/d/1Kc_7ctF5K9hYOSOQdqtkuE0jKle-biiF/view?usp=sharing)).

---

---

## 📬 Contact

* **LinkedIn:** https://www.linkedin.com/in/mahdi-alhajji-7560b1371?utm_source=share_via&utm_content=profile&utm_medium=member_ios
* **Email:** mahdi.2694@hotmail.com

**Prepared by:** Mahdi Alhajji
