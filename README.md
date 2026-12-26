# 🌙 Zippto Night Owl Analytics

**End-to-End Data Analytics Project | Python | SQL Server | Power BI**

## 📌 Project Overview

Zippto Night Owl Analytics is an end-to-end data analytics project focused on analyzing night-time food delivery operations. The project explores order patterns, delivery performance, profitability, customer retention and refund behaviour to identify business opportunities and operational challenges.

The analysis uses Python for data cleaning and exploratory data analysis, SQL Server for business queries, and Power BI for interactive dashboard development.

## 🎯 Project Objectives

- Analyze Day vs Night order performance.
- Identify city-wise order distribution and revenue.
- Evaluate delivery performance and contribution margins.
- Understand customer retention and repeat purchase behaviour.
- Compare refund rates between Day and Night orders.
- Validate data quality and timestamp consistency.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning and analysis |
| Pandas & NumPy | Data manipulation |
| Matplotlib & Seaborn | Exploratory data visualization |
| SQL Server | Business queries and analysis |
| Power BI | Interactive dashboard development |
| Jupyter Notebook | Python development |

## 📊 Dashboard Overview

The Power BI dashboard contains four interactive pages:

### 1. Night Delivery Overview
- Total Delivered Orders
- Night Order Share
- Night Orders
- Average Order Value
- Net GMV
- City-wise Night Orders
- Orders by Time Band

### 2. Delivery & Profitability Analysis
- Day vs Night delivery performance
- Contribution margin comparison
- City-wise Night profitability
- Revenue and operating cost analysis

### 3. Customer Retention & Refund Analysis
- Total Night Customers
- Repeat Night Customers
- Night Repeat Rate
- Night Refund Rate
- Customer retention analysis
- Day vs Night refund comparison

### 4. Data Quality Analysis
- Raw order validation
- Test order removal
- Duplicate record validation
- Timestamp format validation
- Data retention rate

## 📈 Key Business Insights

- Analyzed **335,647 valid unique orders** after data cleaning.
- Identified **29,343 Night delivered orders** since launch.
- Night orders contributed **16.89%** of since-launch delivered orders.
- Night Average Order Value was ₹475.08 compared with ₹575.30 during the Day.
- Night repeat customer rate was **85.72%**.
- Night refund rate was **4.63%**, compared with 2.77% during the Day.
- Night contribution margin per order was negative at ₹21.52.
- Hyderabad and Gurugram recorded the highest negative Night contribution margins per order.

## 🔍 Business Questions

1. How many orders were successfully delivered?
2. What is the city-wise Net GMV?
3. What percentage of orders are placed at Night?
4. How does Average Order Value differ between Day and Night?
5. How does delivery performance vary by time band?
6. Is Night delivery profitable?
7. Which cities have the highest Night contribution margin?
8. What percentage of Night customers make repeat purchases?
9. How do refund rates compare between Day and Night?
10. Are there duplicate records or test orders?
11. Are timestamps standardized to IST?
12. How does the free-delivery experiment compare with the control group?

## 📁 Project Structure

```text
Zippto_Night_Owl_Analytics/
│
├── Notebooks/
│   ├── 01_Data_Cleaning.ipynb
│   └── 02_Exploratory_Data_Analysis.ipynb
│
├── SQL/
│   ├── 01_Q1_Delivered_Orders.sql
│   ├── 02_Q2_Net_GMV_By_City.sql
│   ├── 03_Q3_Night_Order_Share.sql
│   ├── 04_Q4_Day_Night_AOV.sql
│   ├── 05_Q5_On_Time_Performance.sql
│   ├── 06_Q6_Contribution_Margin.sql
│   ├── 07_Q7_City_Night_Margin.sql
│   ├── 08_Q8_Night_Repeat_Rate.sql
│   ├── 09_Q9_Refund_Rate.sql
│   ├── 10_Q10_Duplicate_Rows.sql
│   ├── 11_Q11_UTC_Timestamp_Rows.sql
│   └── 12_Q12_Experiment_Analysis.sql
│
├── Dashboard_Screenshots/
│
├── Zippto_Night_Owl_Analytics.pbix
│
└── README.md
```

## 💡 Conclusion

This project demonstrates an end-to-end data analytics workflow, from data cleaning and exploratory analysis to SQL-based business analysis and interactive Power BI reporting. It highlights important opportunities to improve Night delivery profitability, reduce refunds and understand customer purchasing behaviour.

---

**Developed by:** Mayuri Borkar

**Domain:** Food Delivery Analytics | Business Intelligence | Data Analytics
