# Olist E-Commerce Sales Analysis Dashboard

## Overview

This project presents an end-to-end Business Intelligence workflow using the Olist Brazilian E-Commerce dataset from Kaggle. The project was built using PostgreSQL for data storage, validation, transformation, and BI view modeling, while Power BI was used for interactive dashboarding and business analysis.

The main goal of this project was to analyze sales performance, customer behavior, delivery performance, reviews, payments, and product category trends using a scalable BI workflow.

---

## Dataset

Dataset Source:

[https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

The dataset contains information related to:

* Customers
* Orders
* Payments
* Products
* Sellers
* Reviews
* Geolocation
* Product Categories

---

# Tech Stack

* PostgreSQL
* SQL
* Power BI
* Power Query
* DAX

---

# Project Workflow

## 1. Data Import & Database Setup

Raw CSV datasets from Kaggle were imported into PostgreSQL using SQL `COPY` commands.

### Tables Created

* olist_customers_dataset
* olist_orders_dataset
* olist_order_items_dataset
* olist_order_payments_dataset
* olist_order_reviews_dataset
* olist_products_dataset
* olist_sellers_dataset
* olist_geolocation_dataset
* product_category_name_translation

### Database Optimization

Indexes were created on frequently queried columns such as:

* order_id
* customer_id
* product_id
* seller_id
* order_purchase_timestamp

This improved query performance and BI reporting efficiency.

---

## 2. Data Validation

Data validation checks were performed before analysis.

### Validation Steps

* Row count validation
* NULL checks
* Duplicate checks
* Key uniqueness validation
* Distinct category checks
* Referential integrity validation

### Example Validation Queries

```sql
SELECT COUNT(*) FROM olist_orders_dataset;
```

```sql
SELECT order_id, COUNT(*)
FROM olist_orders_dataset
GROUP BY order_id
HAVING COUNT(*) > 1;
```

```sql
SELECT DISTINCT order_status
FROM olist_orders_dataset;
```

---

## 3. Data Transformation & BI Modeling

Instead of importing multiple raw tables directly into Power BI, optimized BI views were created in PostgreSQL.

This approach:

* Reduced Power BI model complexity
* Centralized transformations
* Improved reporting performance
* Simulated a real-world BI architecture

### BI Views Created

* bi_dim_product
* bi_fact_order
* bi_fact_sales
* bi_fact_review_latest
* bi_payments_order

### Key Transformations

* Product category translation
* Delivery day calculation
* Late delivery flag generation
* Product volume calculation
* Payment aggregation
* Review deduplication

---

## 4. Exploratory Analysis Using SQL

Business analysis queries were written in SQL before visualization.

### Analysis Performed

* Monthly revenue trend
* Top categories by revenue
* Order status analysis
* Review score analysis
* Delivery performance analysis
* Customer state revenue analysis

### Example Query

```sql
SELECT
    category,
    ROUND(SUM(price)::numeric, 2) AS revenue
FROM bi_fact_sales
GROUP BY category
ORDER BY revenue DESC
LIMIT 10;
```

---

# Power BI Dashboard

Interactive dashboards were created in Power BI for business reporting and KPI analysis.

---

## Dashboard Pages

### 1. Executive Overview Dashboard

This dashboard provides high-level KPIs and overall business performance.

#### KPIs Included

* Revenue
* Orders
* Customers
* Average Order Value (AOV)
* On-time Delivery %
* Average Rating
* Year-over-Year Growth %

#### Visuals Included

* Orders by Month
* Revenue Trend
* Orders Status Share
* Revenue by State
* Top Categories by Revenue

### Dashboard Preview

![Executive Dashboard](screenshots/overview_dashboard.png)

---

## 2. Sales Trend Dashboard

Focused on sales growth and revenue analysis over time.

### Dashboard Preview

![Sales Dashboard](screenshots/sales_dashboard.png)

---

## 3. Categories & Product Dashboard

Analyzed product category performance and product-level insights.

### Dashboard Preview

![Category Dashboard](screenshots/categories_dashboard.png)

---

## 4. Customer Dashboard

Focused on customer distribution, customer behavior, and location analysis.

### Dashboard Preview

![Customer Dashboard](screenshots/customer_dashboard.png)

---

## 5. Delivery & Logistics Dashboard

Analyzed delivery performance and shipping-related metrics.

### Dashboard Preview

![Delivery Dashboard](screenshots/delivery_dashboard.png)

---

## 6. Reviews Dashboard

Focused on customer ratings and review distribution.

### Dashboard Preview

![Reviews Dashboard](screenshots/reviews_dashboard.png)

---

## 7. Payment Dashboard

Analyzed payment methods and installment trends.

### Dashboard Preview

![Payment Dashboard](screenshots/payment_dashboard.png)

---

# Key Insights

* Most orders were successfully delivered.
* Revenue showed steady monthly growth.
* A small number of product categories generated a major share of total revenue.
* Customer ratings were generally positive.
* Certain states contributed significantly more revenue than others.
* Late deliveries impacted customer experience in some regions.

---

# Skills Demonstrated

* SQL Data Validation
* PostgreSQL Database Design
* BI View Modeling
* Data Transformation
* Power BI Dashboarding
* KPI Analysis
* Business Intelligence Workflow
* Data Visualization
* Analytical Thinking

---

# Author

Anchal Raj
