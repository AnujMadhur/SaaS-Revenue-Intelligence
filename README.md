# 📈 SaaS Revenue Intelligence & Churn Analytics System
### Python · PostgreSQL · Power BI · Advanced SQL

![Python](https://img.shields.io/badge/Python-3.x-blue?style=flat&logo=python)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-15-blue?style=flat&logo=postgresql)
![PowerBI](https://img.shields.io/badge/Power%20BI-7%20Dashboards-yellow?style=flat&logo=powerbi)
![Status](https://img.shields.io/badge/Status-Completed-green?style=flat)
![Records](https://img.shields.io/badge/Records-500K%2B-red?style=flat)

---

## 📌 Project Overview

An end-to-end SaaS analytics system that transforms **500,000+ raw e-commerce transactions** into a subscription-based revenue intelligence platform. The system tracks Monthly Recurring Revenue (MRR), identifies churn risk customers, performs cohort retention analysis, and calculates Customer Lifetime Value — delivered through 7 interactive Power BI dashboards.

Think of this as building the analytics brain of a company like Spotify or Netflix — tracking where revenue comes from, who might cancel, and who the most valuable customers are.

---

## 🗂️ Project Structure

```
📁 saas-revenue-intelligence/
 ├── 📁 python_notebook/
 │   └── 📓 SaaS_Revenue_Analytics.ipynb       → Full ETL pipeline & data modeling
 ├── 📁 sql/
 │   ├── 📄 01_rfm_customer_segmentation.sql    → 8-tier customer segmentation
 │   ├── 📄 02_churn_risk_scoring.sql            → 0-100 churn risk scoring model
 │   ├── 📄 03_cohort_retention_analysis.sql     → Month-over-month retention tracking
 │   ├── 📄 04_mrr_growth_accounting.sql         → MRR breakdown and growth tracking
 │   └── 📄 05_customer_lifetime_value.sql       → CLV calculation and tiering
 ├── 📁 data/
 │   └── 📁 sample/                             → Sample CSV reference files
 ├── 📁 dashboards/                             → 7 Power BI dashboard screenshots
 └── 📄 README.md
```

---

## 🛠️ Tech Stack

| Tool | Purpose |
|------|---------|
| Python 3.x | Data cleaning, transformation, and ETL pipeline |
| Pandas | Data manipulation and SaaS data modeling |
| SQLAlchemy + psycopg2 | Connecting Python to PostgreSQL |
| PostgreSQL | Advanced analytics database |
| pgAdmin | PostgreSQL management and SQL execution |
| Power BI | 7 interactive business intelligence dashboards |
| Jupyter Notebook | Development and exploration environment |

---

## 📊 Dataset

- **Source:** UCI Online Retail Dataset
- **Raw Size:** 541,909 transactions
- **After Cleaning:** 392,692 rows
- **SaaS Model:** 13,054 monthly subscription records
- **Key Columns:** CustomerID, InvoiceDate, InvoiceNo, Quantity, UnitPrice, Revenue, Country

---

## 🔧 What Was Done

### 1. Data Cleaning (Python)
- Removed **149,217 bad rows** (27.5%) — missing customer IDs, negative quantities, zero prices
- Fixed date column from text format to proper datetime
- Calculated Revenue = Quantity × UnitPrice for each transaction
- Removed duplicate entries

### 2. Data Modeling — E-Commerce to SaaS Transformation (Python)
This is the core of the project. Individual purchase transactions were converted into a monthly subscription model:

```
BEFORE: 392,692 individual transaction rows
  CustomerID | Date       | Item   | Revenue
  17850      | 01-Dec     | Candle | £25
  17850      | 05-Dec     | Mug    | £12
  17850      | 18-Dec     | Frame  | £40

AFTER: 13,054 monthly MRR rows
  CustomerID | Month    | MRR | Transactions
  17850      | Dec-2010 | £77 | 3
```

Each customer's monthly spending became their **MRR (Monthly Recurring Revenue)** — treated like a subscription fee.

### 3. Synthetic Data Generation (Python)
- Generated **13,996 support tickets** with realistic sentiment distribution
- Generated **9,359 usage logs** per customer per month
- This simulates the full data environment of a real SaaS company

### 4. PostgreSQL Loading (5 Tables)

| Table | Rows | Description |
|-------|------|-------------|
| transactions | 392,692 | All cleaned purchase records |
| mrr_subscriptions | 13,054 | Monthly MRR per customer |
| customer_analysis | 4,338 | RFM scores per customer |
| support_tickets | 13,996 | Synthetic support data |
| usage_logs | 9,359 | Synthetic usage activity |

### 5. Advanced SQL Analysis (5 Queries)

#### Query 1 — RFM Customer Segmentation
Segments every customer into 8 tiers using Recency, Frequency, and Monetary scores via `NTILE(5)` window function:

| Segment | Description |
|---------|-------------|
| Champion | Recent, frequent, high spender |
| Loyal | Regular buyers with good history |
| Potential Loyalist | Recent buyers with growing frequency |
| At Risk | Previously good, recently inactive |
| Hibernating | Low scores across all dimensions |
| Lost | No activity in very long time |

#### Query 2 — Churn Risk Scoring (0–100)
Assigns each customer a risk score based on 3 weighted factors:
- MRR decline percentage (up to 40 points)
- Days since last purchase (up to 30 points)
- Negative support tickets (up to 30 points)

| Score | Risk Level | Action |
|-------|-----------|--------|
| 70–100 | Critical | Immediate outreach |
| 50–69 | High Risk | Retention email this week |
| 30–49 | Medium Risk | Monitor and check in |
| 0–29 | Low Risk | No action needed |

#### Query 3 — Cohort Retention Analysis
Tracks month-over-month retention rates by customer cohort using `DATE_TRUNC`, `AGE()`, and multi-level CTEs.

#### Query 4 — MRR Growth Accounting
Breaks down monthly revenue change into: New MRR, Expansion, Contraction, Reactivation, and Churned MRR using `LAG()` window function.

#### Query 5 — Customer Lifetime Value (CLV)
Calculates actual and predicted annual CLV per customer. Tiers customers into VIP (>$10K), High Value, Medium Value, and Low Value segments.

### 6. Power BI — 7 Dashboards
- Revenue Overview — Total MRR of $8.89M and monthly trends
- MRR Growth Accounting — New vs Churned vs Expansion breakdown
- Customer Segmentation — RFM segment distribution
- Churn Risk Analysis — Risk score distribution by category
- Cohort Retention — Retention heatmap by cohort month
- Customer Lifetime Value — CLV tiers and top 100 customers
- Support Analytics — Ticket volume and negative sentiment trends

---

## 💡 Key Business Insights

- 📌 **Total MRR: $8.89 Million** across all active customers
- 📌 **Net MRR Growth: -$0.78M** — churned revenue ($3.16M) exceeded new customer revenue ($2.22M)
- 📌 **75–80% of customers churned within Month 1** — indicates an onboarding/activation problem
- 📌 **Hibernating segment = 24.69%** of all customers — largest reactivation opportunity
- 📌 **2.31% customers flagged as Critical Churn Risk** — needing immediate action

---

## 🚀 How to Run This Project

### Prerequisites
```bash
pip install pandas numpy psycopg2-binary sqlalchemy openpyxl jupyter
```

### Step 1 — Download the Dataset
Download the **UCI Online Retail Dataset** from:
👉 https://archive.ics.uci.edu/dataset/352/online+retail

Place the file in `data/raw/` folder.

### Step 2 — Set Up PostgreSQL
Install PostgreSQL and create the database:
```sql
CREATE DATABASE saas_analytics;
```

### Step 3 — Run the Notebook
```bash
jupyter notebook
```
Open `SaaS_Revenue_Analytics.ipynb`. Update the connection cell:
```python
engine = create_engine('postgresql+psycopg2://postgres:YOUR_PASSWORD@localhost:5432/saas_analytics')
```
Run all cells — 5 CSV files will be generated and loaded into PostgreSQL automatically.

### Step 4 — Run SQL Files in pgAdmin
Open each file in pgAdmin Query Tool and run in order:
```
01_rfm_customer_segmentation.sql   → Run first
02_churn_risk_scoring.sql           → Run second
03_cohort_retention_analysis.sql    → Run third
04_mrr_growth_accounting.sql        → Run fourth
05_customer_lifetime_value.sql      → Run fifth
```

### Step 5 — Connect Power BI
1. Open Power BI Desktop
2. Get Data → PostgreSQL database
3. Server: `localhost` | Database: `saas_analytics`
4. Import all tables and build dashboards using the screenshots in `dashboards/` as reference

---

## 📸 Dashboard Previews

> See the `dashboards/` folder for screenshots of all 7 Power BI dashboards.

---

## 🧠 SQL Concepts Used

- **CTEs** (Common Table Expressions) — multi-step query logic
- **Window Functions** — LAG(), ROW_NUMBER(), NTILE(), PARTITION BY
- **Date Functions** — DATE_TRUNC(), AGE(), TO_DATE()
- **Conditional Aggregation** — CASE WHEN inside SUM()
- **Subqueries** — nested SELECT statements
- **COALESCE** — handling NULL values gracefully

---

## 🤝 Connect With Me

Feel free to reach out if you have any questions or suggestions about this project!

---

⭐ **If you found this project helpful, please give it a star!**
