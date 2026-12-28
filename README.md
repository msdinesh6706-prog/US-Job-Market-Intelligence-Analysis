# US Job Market Intelligence & Compensation Analysis

An end-to-end data analytics project evaluating **742 US data-domain job postings** across 42 attributes using **MySQL**, **Python (Pandas & SciPy)**, and **Power BI**.

---

## Key Analytical Findings
- **Market Average Salary:** **$101.5K** across 742 postings and 343 companies in 60 industries, with core listings clustering between $75K and $125K.
- **Top Skill Driver:** Python appears in **53.0%** of postings and shows the strongest positive salary correlation (**r = +0.32**), frequently co-occurring with SQL (**r = +0.37**).
- **Education Impact (ANOVA):** One-way ANOVA comparing Ph.D. ($116K avg) vs. Master's ($106K avg) roles confirmed a statistically significant salary premium (**F = 5.93, p = 0.015**).
- **Seniority Multiplier:** Senior roles average **$122K** compared to **$71K** for junior postings.
- **Geographic Hubs:** California (152 jobs, $124K avg), Massachusetts (103 jobs, $107K avg), and New York (72 jobs) lead hiring volume.

---

## Interactive Power BI Dashboard (5 Pages)

### 1. Executive Overview
![Overview Dashboard](images/page1_overview.png)

### 2. Geographical Analysis
![Geographical Analysis](images/page2_geographical_analysis.png)

### 3. Companies & Roles Breakdown
![Companies and Roles](images/page3_companies_roles.png)

### 4. Skills & Compensation Analysis
![Skill and Pay](images/page4_skill_pay.png)

### 5. Executive Insights & Strategy Recommendations
![Executive Insights](images/page5_executive_insights.png)

---

## Project Deliverables & Repository Structure
- `data/job_cleaned.csv` — Cleaned 742-row dataset
- `sql/job_market_analysis.sql` — MySQL data cleaning, regex rating extraction, and exploratory queries
- `notebooks/job_market_statistical_analysis.ipynb` — Python correlation matrix, salary histogram, and ANOVA test
- `powerbi/Job_Market_Analysis.pbix` — 5-page interactive Power BI workbook
- `reports/US_Job_Market_Intelligence_Report.pdf` — 4-page executive summary & strategic recommendations
- `reports/US_Job_Market_Intelligence_Presentation.pptx` — 9-slide stakeholder presentation deck
- `images/` — High-resolution screenshots of all 5 Power BI report pages
