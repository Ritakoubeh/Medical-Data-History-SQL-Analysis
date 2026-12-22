# 🏥 Medical Data History — Relational SQL Analysis & Data Quality Audit

**Author:** Reem Koubeh  
**Program:** DataMites – Certified Data Analyst (CDA) Internship  
**Project ID:** PRSQL-02 | **Team ID:** PTID-CDA-OCT-26-11138  
**Tools:** MySQL, MySQL Workbench, SQL  

---

## 📌 Project Overview
This project presents an end-to-end relational database exploration and data quality audit of a healthcare dataset (`project_medical_data_history`). The database models hospital operations across four interconnected tables: `patients`, `admissions`, `doctors`, and `province_names`.

The analysis is structured into three progressive phases:
1. **Section 0 — Structural Schema Audit:** Inspecting table structures, primary/foreign key relationships, and role-based database permissions (`SELECT`-only).
2. **Section 1 — Core Analytical Queries (Queries #1–#34):** Answering 34 clinical, demographic, and operational questions using joins, subqueries, conditional aggregations, date functions, string manipulations, and window functions (`DENSE_RANK`), backed by verification checks.
3. **Section 2 — Extended Data Quality & KPI Verification (Bonus Queries #1–#4):** Deep-dive clinical KPIs and data integrity checks developed beyond the core requirements.

---

## 🗂️ Repository Structure
```text
├── README.md                                              # Project summary, key insights & documentation guide
├── medical_data_analysis.sql                              # Complete SQL script (Schema Audit + 34 Core + 4 Extended Queries)
└── Medical_Data_History_Documentation_Reem_Koubeh.pdf     # Full illustrated report with query outputs and analytical notes
```

---

## 📊 Key Analytical Findings & Clinical Insights
All metrics below are directly verified from executed SQL queries:

* **Patient Demographics:** The database comprises **4,530 patients** (**2,468 males** and **2,062 females**), spanning **93 distinct birth years** from **1918** to **2018** (with **623 patients** born in the 1970s and **55** in 2010).
* **Clinical Obesity Prevalence:** Applying the standard clinical threshold (`BMI >= 30`), **2,222 out of 4,530 patients (49.05%)** are classified as obese.
* **Allergy Distribution:** Across **63 distinct allergy entries**, **Penicillin** (**1,082 patients**) and **Codeine** (**305 patients**) are the most frequent, while **2,059 patients** have no documented allergies (`NULL`).
* **Hospital Utilization & Readmissions:** Out of **5,067 total admissions**, **481 visits (9.49%)** were same-day discharges. Among the **11** repeat diagnosis pairs, **Congestive Heart Failure** accounted for **5** readmissions, whereas all **26** Dementia admissions represented unique patients.
* **Geographic Distribution:** Patients span **93 cities**, with **Hamilton** (**1,938 patients**) and province **ON** representing the largest patient concentration.

---

## 🔍 Data Quality & Governance Observations
* **Temporal Anomaly in Admission Dates:** Calculating average length of stay returned **-211.91 days**, uncovering records where `discharge_date` is recorded earlier than `admission_date`—highlighting an essential data cleaning step prior to operational reporting.
* **Categorical & Missing Value Standardization:** Standardizing the **2,059** `NULL` allergy records to `'NKA'` and consolidating inconsistent entries (e.g., `'Sulfa'` at **157** vs. `'Sulfa Drugs'` at **71**) via controlled lookup tables would strengthen clinical data integrity.
* **Referential Integrity & Access Control:** Primary key audits confirmed **0 duplicate `province_id` entries** in `province_names`, and read-only (`SELECT`-only) permissions properly safeguard source tables against unintended modifications.

---

## 📄 Full Documentation
For step-by-step SQL queries, executed output screenshots, and detailed technical notes, please view the full report:  
👉 **[Medical_Data_History_Documentation_Reem_Koubeh.pdf](./Medical_Data_History_Documentation_Reem_Koubeh.pdf)**
