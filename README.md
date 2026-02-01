## Bank ATM Operations & Customer Segmentation Analysis

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-316192?style=for-the-badge&logo=postgresql&logoColor=white) ![Data Analysis](https://img.shields.io/badge/Data_Analysis-SQL-orange?style=for-the-badge)

## Project Overview
This project simulates a real-world banking environment using **PostgreSQL**. The goal is to analyze ATM network performance and segment customers based on their transaction behaviors.

The project involves designing a relational database schema, generating **100,000+ synthetic transactions** using advanced SQL functions, and performing data analysis to drive operational and marketing insights.

## 📂 Repository Structure

| File Name | Description |
| :--- | :--- |
| **`01_schema_and_data_generation.sql`** | Database schema design (`atm_devices`, `transactions`) and synthetic data generation using `GENERATE_SERIES` & `RANDOM`. |
| **`02_operational_analysis.sql`** | Analysis of ATM usage, hourly transaction traffic (peak hours), and cumulative cash flow tracking. |
| **`03_customer_segmentation.sql`** | Customer profiling based on spending habits using Rule-Based Segmentation (VIP, Loyal, Regular). |

## 🛠️ Key Techniques & SQL Skills
This project demonstrates proficiency in the following SQL concepts:

* **Advanced Data Generation:** Creating realistic datasets using `GENERATE_SERIES()`, `RANDOM()`, and probability distribution logic (`CASE WHEN`).
* **Window Functions:** Using `SUM() OVER(...)` for running totals (cumulative analysis).
* **CTEs (Common Table Expressions):** simplifying complex queries for better readability.
* **Data Aggregation:** `GROUP BY`, `EXTRACT(HOUR)`, and `JOIN` operations for reporting.
* **Conditional Logic:** Implementing business rules for customer segmentation with `CASE WHEN`.

## Analysis Highlights

### 1. Operational Analysis
* Identified high-traffic ATMs and analyzed transaction volume distribution.
* Determined peak operation hours to optimize cash replenishment schedules.
* Calculated cumulative cash withdrawals per ATM to monitor liquidity.

### 2. Customer Segmentation (CRM)
Customers were segmented into three categories based on their transaction volume and frequency:
 **VIP Customers:** High-value clients with total transactions exceeding **300,000 TL**.
 **Loyal Customers:** Frequent users with more than **110 transactions**.
 **Regular Customers:** Standard users falling below the high-frequency thresholds.

## How to Run the Project
1.  Create a database in PostgreSQL.
2.  Run the scripts in the following order:
    1.  `01_schema_and_data_generation.sql` (Setup & Data Load)
    2.  `02_operational_analysis.sql` (View Reports)
    3.  `03_customer_segmentation.sql` (View Customer Segments)

---
*Developed by Mehmet Can Gülseroğlu as a Data Analytics Portfolio Project.*