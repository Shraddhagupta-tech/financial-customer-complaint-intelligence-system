# Financial Customer Complaint Intelligence

**An end-to-end data analytics project focused on identifying customer experience issues, complaint trends, and response patterns in the financial services industry.**

---

## 1. Project Overview

Financial institutions receive thousands of consumer complaints related to credit cards, loans, payment services, other financial products.

However, analysing complaint volume alone does not provide a complete understanding of customer dissatisfaction or operational problems.

**Financial Customer Complaint Intelligence** aims to transform raw consumer complaint data into meaningful business insights by analysing complaint distribution, recurring issues, company response patterns, and changes in complaint trends over time.

The project uses the **Consumer Financial Protection Bureau (CFPB) Consumer Complaint Database** to investigate customer experience risks and identify areas that may require attention from financial institutions.

## 2. Business Problem

Financial institutions need to understand more than how many complaints they receive.

They need to identify:

- Which financial products generate the highest complaint volumes?
- Which issues are occuring frequently?
- Which complaint categories are increasing over time?

This project addresses these questions through structured SQL analysis, data processing,  and interactive data visualization.

## 3. Project Objectives

The primary objectives are to:

1. Analyse consumer complaint distribution across financial products and companies.
2. Identify recurring complaint categories.
3. Evaluate company response performance using complaint response indicators.
4. Examine complaint growth trends over time.
5. Present findings through interactive Power BI dashboards.
6. Translate analytical results into actionable business insights.

## 4. Dataset

**Source:** Kaggle

**Dataset:** CFPB Consumer Complaint Database

The dataset contains publicly available consumer complaints submitted to financial companies.

### Relevant Dataset Fields

| Field             | Description                                         |
| ----------------- | --------------------------------------------------- |
| Date received     | Date the complaint was received                     |
| Product           | Financial product associated with the complaint     |
| Sub-product       | More specific product classification                |
| Issue             | Main complaint category                             |
| Sub-issue         | Detailed complaint classification                   |
| Company           | Financial institution associated with the complaint |
| State             | Consumer's state                                    |
| Submitted via     | Channel used to submit the complaint                |
| Company response  | Company's response to the complaint                 |
| Timely response   | Whether the company responded on time               |
| Consumer disputed | Whether the consumer disputed the response          |

*Dataset fields and availability may vary depending on the downloaded dataset version.*

## 5. Technology Stack

| Technology | Purpose                                        |
| ---------- | ---------------------------------------------- |
| PostgreSQL | Relational database and analytical queries     |
| SQL        | Data exploration, transformation, and analysis |
| Python     | Data processing and statistical analysis       |
| Pandas     | Data manipulation and cleaning                 |
| NumPy      | Numerical operations                           |
| Power BI   | Interactive dashboards and data visualization  |
|            |                                                |

## 6. Analytical Scope

The project focuses on the following analytical areas:

### 6.1 Complaint Volume Analysis

- Total complaint volume.
- Product-wise complaint distribution.
- Complaint submission channel analysis.

### 6.2 Company Response Analysis

- Timely versus untimely response distribution.
- Response performance across financial products.
- Change in timely and untimely response over time.

### 6.3 Complaint Trend Analysis

- Monthly and yearly complaint trends.
- Complaint growth rates.
- Product-wise complaint growth.
- Identification of complaint categories growing faster than the overall complaint rate.

### 6.4 Recurring Complaint Pattern Analysis

- Identification of frequently reported issues.
- Product and issue combinations.
- Comparison of complaint patterns across financial products.



## 7. Project Workflow

The project follows a structured analytical workflow:

```text
CFPB Consumer Complaint Database
              |
              v
       Data Collection
              |
              v
      Data Understanding
              |
              v
     Data Cleaning & Preparation
              |
              v
      PostgreSQL Database
              |
              v
        SQL Analysis
              |
              v
        Power BI Dashboard
              |
              v
       Business Insights
```

## 8. SQL Implementation

PostgreSQL is used as the primary database for storing and analysing consumer complaint records.

The SQL implementation covers multiple analytical requirements using:

- Aggregate functions.
- GROUP BY and HAVING.
- INNER JOIN and LEFT JOIN.
- Subqueries and correlated subqueries.
- Common Table Expressions (CTEs).
- Window functions.
- CASE statements.
- Date and time functions.
- Ranking and comparative analysis.
- Percentage and growth calculations.

The objective is to answer business-oriented analytical questions rather than simply execute isolated SQL queries.

## 9. Power BI Dashboard

The Power BI component presents analytical findings through interactive visualizations.

The dashboard is organized into four pages to cover different aspects of financial customer complaints.

**Dashboard Page 1 –Executive Overview**

- Total complaints
- Timely response rate
- Untimely response rate
- Complaint volume trend

**Dashboard Page 2 – Product Analysis**

- Complaints by product
- Product-wise complaint share
- Monthly product trends
- Product comparison

**Dashboard Page 3 – Issue Analysis**

- Top complaint issues
- Issue-wise complaint distribution
- Yearly issue trends
- Monthly issue trends

**Dashboard Page 4 – Response Performance**

- Timely versus untimely responses
- Response performance by product
- Response performance by issue
- Response trends over time



## 10. Key Performance Indicators (KPIs)

The project focuses on the following metrics:

| KPI                          | Purpose                                                  |
| ---------------------------- | -------------------------------------------------------- |
| Total Complaints             | Measures overall complaint volume                        |
| Timely Response Rate         | Measures the proportion of timely company responses      |
| Untimely Response Rate       | Measures the proportion of untimely responses            |
| Complaint Growth Rate        | Tracks changes in complaint volume                       |
| Product-wise Complaint Share | Measures each product's contribution to total complaints |
| Recurring Issue Frequency    | Identifies frequently reported complaint categories      |
|                              |                                                          |


## 11. Repository Structure

```text
Financial-Customer-Complaint-Intelligence/
│
├── data/
│   ├── cleaned.csv
|   └── raw.csv
│
├── notebook/
│   ├── data_cleaning.ipynb
│   └── table.ipynb
│
├── powerbi/
│   └── dashboard/
│
├── sql/
│   ├── 1overall_complaint_performance.sql
|   ├── 2product_performance_analysis.sql
│   ├── 3issue_and_complaint_analysis.sql
|   └── 4response_performance_analysis.sql
|
├── .env (contains databse info)
|
├── .gitignore
|
└── README.md
```

## 12. How to Explore the Project

1. Clone the repository.
2. Download the CFPB Consumer Complaint Database from the official source or use raw data provided in this repository.
3. Import the dataset into PostgreSQL.
4. Explore the SQL scripts in the `sql/` directory.
5. Review the Python analysis.
6. Open the Power BI dashboard file to explore the visualizations.

##

## 13. Author

Shraddha Gupta

---

**If you find this project interesting, feel free to explore the repository and share your feedback.**
