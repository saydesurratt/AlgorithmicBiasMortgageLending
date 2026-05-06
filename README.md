# AlgorithmicBiasMortgageLending

## Overview

This project explores potential algorithmic and demographic bias in loan approval datasets through SQL analysis, data cleaning, preprocessing, and database integration.

The project investigates how loan approval outcomes vary across:
- gender
- education
- marital status
- geographic property area

Using Python, PostgreSQL, Pandas, and SQL, the dataset was cleaned, standardized, and loaded into a relational database for structured fairness analysis.

---

# Academic Disclaimer

This project was created strictly for academic and research purposes to explore demographic trends within a loan approval dataset.

The analyses presented in this project do **not** prove discrimination or unfair lending practices. Loan approval decisions are complex and may be influenced by additional financial factors not fully captured within this analysis, such as:

- credit history
- overall income
- debt obligations
- employment stability
- dual-income households among married applicants

As a result, differences in approval rates across demographic groups should be interpreted as statistical patterns within the dataset rather than definitive evidence of bias.

The purpose of this project is to demonstrate data cleaning, database integration, SQL analysis, and exploratory fairness research within the context of computational social science and algorithmic decision-making systems.

---

# Objectives

- Clean and preprocess raw loan application datasets
- Build a relational database pipeline
- Analyze loan approval trends across demographic groups
- Investigate potential disparities in approval outcomes
- Create reusable SQL-based fairness analysis workflows

---

# Tech Stack

- Python
- Pandas
- PostgreSQL
- SQLAlchemy
- SQL

---

# Project Structure

```bash
algorithmic-bias-loan-analysis/
│
├── data/
│   ├── raw/
│   └── cleaned/
│
├── scripts/
│   ├── clean.py
│   └── loanloader.py
│
├── sql/
│   ├── schema.sql
│   └── queries.sql
│
├── database/
│   └── loans.db
│
└── README.md
```

---

# Data Cleaning Pipeline

The cleaning pipeline:
- removes duplicate records
- standardizes column names
- handles missing values
- exports cleaned datasets for analysis

Example preprocessing logic:

```python
df.columns = df.columns.str.strip().str.lower()
```

Missing values are handled by:
- replacing categorical null values with `"N/A"`
- replacing numerical null values using column means

---

# Database Integration

The cleaned datasets are loaded into PostgreSQL and SQLite for querying and analysis.

Tables created:
- `loan_train`
- `loan_test`

Example loading logic:

```python
pd.read_csv("data/cleaned/cleaned_loan-train.csv").to_sql(
    "loan_train",
    engine,
    schema="loan",
    if_exists="replace",
    index=False
)
```

---

# SQL Fairness & Bias Analysis

The project includes demographic fairness analysis queries focused on:
- female loan approval patterns
- gender-based approval comparisons
- approval rates across regions and education levels

---

# Query 1 — Female Loan Approval Summary

This query analyzes:
- female applicants only
- education level
- marital status
- property area
- approval outcomes

## Key Findings

| Education | Married | Property Area | Women Applied | Women Approved | Approval Rate % |
|---|---|---|---:|---:|---:|
| Graduate | No | Semiurban | 28 | 17 | 60.71 |
| Graduate | No | Urban | 23 | 15 | 65.22 |
| Graduate | No | Rural | 15 | 10 | 66.67 |
| Graduate | Yes | Semiurban | 16 | 16 | 100.00 |
| Graduate | Yes | Urban | 6 | 2 | 33.33 |
| Graduate | Yes | Rural | 3 | 0 | 0.00 |
| Not Graduate | No | Semiurban | 6 | 5 | 83.33 |
| Not Graduate | No | Rural | 4 | 2 | 50.00 |
| Not Graduate | No | Urban | 4 | 2 | 50.00 |

## Observations

- Married graduate women in semiurban areas had the highest approval rate.
- Female applicants in rural graduate-married categories had extremely low approval outcomes.
- Approval rates varied significantly depending on geographic area.

---

# Query 2 — Male vs Female Approval Comparison

This query compares:
- male vs female applicants
- approval rates
- education groups
- marital status
- property area

## Example Comparative Results

| Gender | Education | Married | Property Area | Applied | Approved | Approval Rate % |
|---|---|---|---|---:|---:|---:|
| Female | Graduate | No | Semiurban | 28 | 17 | 60.71 |
| Female | Graduate | Yes | Semiurban | 16 | 16 | 100.00 |
| Male | Graduate | Yes | Semiurban | 89 | 75 | 84.27 |
| Male | Graduate | No | Urban | 41 | 28 | 68.29 |
| Male | Not Graduate | Yes | Rural | 18 | 11 | 61.11 |

## Observations

- Male applicants generally had higher approval counts due to larger representation in the dataset.
- Some demographic subgroups displayed substantial approval rate differences.
- Semiurban regions consistently showed stronger approval outcomes across genders.
- The analysis highlights how demographic variables may influence lending decisions.

---

# Features

✅ Automated data cleaning pipeline  
✅ PostgreSQL integration  
✅ SQLite support  
✅ SQL-based fairness analysis  
✅ Demographic approval rate analysis  
✅ Reusable ETL workflow  

---

# Future Improvements

- Add machine learning fairness metrics
- Build predictive loan approval models
- Implement visualization dashboards
- Add bias detection metrics
- Compare demographic approval disparities statistically

---

# Running the Project

## 1. Clean the dataset

```bash
python scripts/clean.py
```

## 2. Load the database

```bash
python scripts/loanloader.py both
```

---

# Research Focus

This project sits at the intersection of:
- algorithmic fairness
- sociology
- data ethics
- database systems
- computational social science

The broader goal is to better understand how demographic variables may influence automated or semi-automated decision-making systems.