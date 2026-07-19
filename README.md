# Week-4-Final-Project-Funnel-Analysis-SQL-Power-BI-
# Client Site Funnel Analysis | LogicStack Data Analysis Internship (Week 4)

## 📌 Project Overview
This is the final project of my Data Analysis Internship at **LogicStack** (July 2026). Acting as a Junior Data Analyst, I analyzed a client's website behavior data to understand how users move through the conversion funnel, where they drop off, and which channels, devices, and regions drive the most revenue. The project combines **SQL** for data exploration and **Power BI** for interactive dashboarding.

## 🎯 Business Scenario
A digital company wanted answers to:
- How users move through the funnel
- Where users drop off
- Which channels bring the most valuable users
- Which devices perform best
- Which regions generate the most revenue

## 🛠️ Tools Used
- **SQL** (PostgreSQL) — data exploration, funnel analysis, revenue analysis, drop-off analysis
- **Power BI** — interactive dashboard with funnel chart, KPI cards, and visual breakdowns

## 🗂️ Dataset
`client_site_dataset.csv` — 21,409 events tracked across 10,000 unique users, capturing user_id, session_id, event_time, event type, device, region, channel, product category, revenue, and bonus flag.

## 📁 Repository Structure
```
├── Client_Site_Analysis_session.sql   # All SQL queries (exploration, funnel, revenue, drop-off)
├── Client_Business_Insights_Dashboard.png  # Power BI dashboard screenshot
├── Business_Insights.png               # SQL, dashboard insights & recommendations
└── README.md
```

## 🔍 Part 1: SQL Analysis

**Task 1 — Data Exploration:** total rows, unique users, unique sessions, and distinct event types.

**Task 2 — Funnel Stage Analysis:** event counts by type, unique users per event, and view → purchase conversion.

**Task 3 — Revenue Analysis:** total revenue, and revenue broken down by region, channel, and device.

**Task 4 — Business Insights Queries:** top 5 users by revenue, best-performing channel, highest-revenue region, and the device with the highest conversion rate.

**Task 5 — Drop-off Analysis:** stage-by-stage drop-off percentages across the funnel (Browse → Add to Cart → Checkout → Purchase), and the funnel stage with the lowest conversion rate.

## 📊 Part 2: Power BI Dashboard
The dashboard includes:
- **KPI Cards:** Total Users, Total Revenue, Total Events, Total Purchases
- **User Journey Funnel Chart:** Browse → Add to Cart → Checkout → Purchase
- **Bar Chart:** Revenue by Channel
- **Column Chart:** Revenue by Region
- **Pie Chart:** Device Distribution
- **Line Chart:** Revenue Trend over Event Time
- **Insight Panel:** biggest drop-off point, best-performing channel, most valuable user segment

![Client Site Dashboard](Client_Business_Insights_Dashboard.png)

## 💡 5 SQL Insights
1. The dataset contains 21,409 events from 10,000 unique users.
2. Browse is the most common event, while Purchase is the least common.
3. Google Ads generated the highest total revenue among all marketing channels.
4. The South region generated the highest revenue.
5. The biggest drop-off happens between Checkout and Purchase, with 70.95% of users leaving before completing their purchase.

## 📈 5 Dashboard Insights
1. Total revenue generated is about $277K.
2. There are 10,000 unique users and 1,004 purchases.
3. Most users move from Browse to Add to Cart, but many leave before purchasing.
4. Google Ads is the best-performing marketing channel.
5. The South region contributes the highest revenue compared to other regions.

## ✅ 3 Business Recommendations
1. **Improve the checkout process** to reduce the high drop-off before purchase.
2. **Invest more in Google Ads** since it brings the highest revenue.
3. **Focus marketing efforts on high-performing regions** while improving performance in lower-performing ones.

## 🚀 Key Takeaway
The single biggest lever for revenue growth here isn't acquisition — it's the checkout-to-purchase step, where nearly 71% of users are lost. Fixing friction at that stage (payment options, form length, trust signals) would likely have a bigger impact than increasing top-of-funnel traffic.

---
**Internship:** LogicStack Data Analysis Internship — July 2026 (Week 4 Final Project)
