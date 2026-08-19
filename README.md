# ESG Risk & Controversy Analysis

## Overview

This project analyzes Environmental, Social and Governance (ESG) risk and controversy exposure across 430 companies.

The analysis focuses on identifying where ESG risk is concentrated across sectors, industries, companies and locations, while also examining controversy severity and its relationship with overall ESG risk.

The project combines SQL-based data preparation with Power BI and DAX to transform raw ESG data into an interactive two-page dashboard for risk analysis and decision-making.

---

## Business Questions

The dashboard was designed to answer:

- Which sectors and industries have the highest ESG risk?
- How are companies distributed across ESG risk levels?
- Which companies have the highest overall ESG risk?
- How do Environmental, Social and Governance risks differ across sectors?
- Which locations have the highest average ESG risk?
- Which sectors have the greatest controversy exposure?
- Which companies have the highest controversy scores?
- How does ESG risk vary across controversy severity levels?

---

## Dashboard Structure

### Page 1 — ESG Risk Overview

Provides an executive view of ESG risk across the companies in the dataset.

**KPIs**
- Total Companies
- Average ESG Risk
- Average Environmental Risk
- Average Social Risk
- Average Governance Risk

**Analysis**
- ESG Risk Score by Sector
- ESG Risk Level Distribution
- Top 10 Industries by ESG Risk Score
- Environmental, Social & Governance Risk by Sector
- Top 10 Companies by Average ESG Risk Score
- Top 10 Cities by Average ESG Risk Score

### Page 2 — ESG Controversy Analysis

Examines where controversy exposure is concentrated and how it relates to ESG risk.

**KPIs**
- Average Controversy Score
- Companies with Controversy
- Elevated Controversy Companies
- Highest Controversy Score

**Analysis**
- Controversy Level Distribution
- Average Controversy Score by Sector
- Top 10 Companies by Controversy Score
- ESG Risk Score by Controversy Level
- Company Risk Profile

---

## Key Insights

- The average ESG risk score across the 430 companies is **21.5**.
- **Energy** has the highest average ESG risk among sectors at **32.3**.
- **Oil & Gas Integrated** has the highest average ESG risk among the analyzed industries at **39.1**.
- **Occidental Petroleum Corporation** records the highest ESG risk among the Top 10 companies at **41.7**, closely followed by Exxon Mobil Corporation at **41.6**.
- Social risk contributes the largest average component of overall ESG risk at **9.1**, compared with Environmental Risk at **5.7** and Governance Risk at **6.7**.
- **403 companies** have recorded controversy exposure.
- The average controversy score is **2.0**, while the highest recorded controversy score is **5.0**.
- **53 companies** fall within the elevated controversy categories.
- Consumer Defensive companies have the highest average controversy score among sectors at **2.5**.

---

## Tools & Technologies

- **PostgreSQL / pgAdmin** — Data cleaning and preparation
- **SQL** — Data transformation, null handling and field standardization
- **Power BI** — Data modeling, analysis and dashboard development
- **DAX** — KPI and analytical measure creation

---

## Data Preparation

The raw dataset required several preparation steps before analysis.

Key transformations included:

- Standardizing missing values represented as `N/A`
- Converting ESG risk fields to numeric data types
- Standardizing controversy and ESG risk fields
- Extracting city and country information from company addresses
- Handling companies without ESG ratings
- Removing records without the required ESG risk information
- Creating a cleaned analytical table for connection to Power BI

---

## Dataset

https://www.kaggle.com/datasets/pritish509/s-and-p-500-esg-risk-ratings

## Repository Structure

```text
ESG-Risk-and-Controversy-Analysis/
│
├── sql/
│   └── esg_data_cleaning.sql
│
├── dashboard/
│   └── ESG_Analysis.pbix
│
├── screenshots/
│   ├── esg-risk-overview.png
│   └── esg-controversy-analysis.png
│
└── README.md
