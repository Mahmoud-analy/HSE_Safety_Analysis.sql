# 📊 Workplace Safety & HSE Data Analytics Project (SQL)

## 📌 Project Overview
This project focuses on analyzing industrial workplace safety data, incidents, and training records using **SQL Server (T-SQL)**. The main goal is to clean unstructured health, safety, and environment (HSE) data, discover the root causes of accidents, and identify gaps in safety training to help organizations achieve a zero-accident workplace.

---

## 🛠️ Data Quality Issues & Cleaning Process
During the initial exploration of the raw datasets, several data quality challenges were identified and successfully resolved using advanced SQL queries:
* **Inconsistent Text & Case Sensitivity**: Standardized columns like `Department` and `Root_Cause` (e.g., merging 'ops' with 'Operations', and combining duplicate PPE compliance records) using `CASE WHEN` and string manipulation functions (`UPPER`, `LEFT`, `SUBSTRING`).
* **Handling Missing Data (NULLs & N/As)**: Transformed missing values and incomplete logs into a unified `'Unknown'` category to protect database integrity and ensure accurate reporting.
* **Smart Filtering**: Handled case-insensitive values inside filters using `LOWER()` function to efficiently capture all failed safety training records.

---

## 📈 Key Insights & Analytical Reports
The SQL analysis generated three critical reports for the executive management:
1. **Accidents & Impact Summary**: Identified a total of **500 incidents** which resulted in a massive loss of **48,352 production days** (Lost Time Injuries - LTI).
2. **Root Cause Analysis**: Grouped and ranked accident causes, revealing that **Human Error** (112 incidents) and **PPE Non-Compliance** (75 incidents) are the primary drivers of workplace danger.
3. **Training Gap Assessment**: Filtered employee safety training logs, discovering that **Defensive Driving** had the highest failure rates among workers, indicating an urgent need for safety training intervention.

---

## 🤖 AI Collaboration
This project was successfully built and optimized through a collaborative process between myself and an **AI Assistant (Gemini)**. The AI collaborated in:
* Architectural planning of the data cleaning workflow.
* Writing and debugging efficient, standard-compliant SQL logic (`CASE WHEN`, `SUBSTRING` capitalization techniques, and `GROUP BY` aggregates).
* Establishing a proper data pipeline roadmap from SQL exploration to documenting insights.

---

## 👨‍💻 How to Run the Queries
1. Import the raw HSE training and incident datasets into your SQL Server instance.
2. Execute the queries inside the `HSE_Safety_Analysis.sql` file to clean the data and reproduce the management reports.
