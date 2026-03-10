# Data Engineer In People Domain Intern Assessment

## 📌 Overview
This repository contains my submission for the Data Engineer Intern technical assessment. It includes the complete ETL pipeline, data modeling, data quality testing, and advanced analytical queries required to process raw ATS data into a structured Data Warehouse schema

## 🏗️ Architecture & Methodology
* **Staging Layer (`models/stgs/`):** Handles raw data casting, deduplication and basic standardization 
* **Data Mart Layer (`models/marts/`):** Joins staging models to apply business logic
* **Testing (`tests/`):** Separated from the transformation logic. Contains data quality assertions
* **Analytics (`analysis/`):** time-series business metrics

## ⚙️ Environment Setup & Execution
The SQL dialect used is **PostgreSQL**

**To run this project locally:**
1. A local PostgreSQL instance is required (you can use provided Dockerized PostgreSQL instance for local development)
2. Run `data_setup/00_init_mock_data.sql` to generate the raw tables and insert mock data. There are intentionally injected edge cases
3. Execute the views in `models/staging/`, followed by `models/marts/dm_hiring_process.sql`
4. Run the queries in the `analysis/` folder to view the final analytical metrics

## 💡 Key Assumptions & Design Choices

**Definition of a "Hire" (Part B.2):** The raw data lacked an explicit `is_hired` status. I defined a successful hire as an application that possesses a `decision_date` AND has > 1 passed interviews

## 📁 Repository Structure
```text
main/
│
├── data_setup/
│   └── 00_init_mock_data.sql      # DDL and mock data with edge cases
│
├── models/                        
│   ├── stgs/                   # Data cleaning and deduplication
│   │   ├── stg_candidates.sql
│   │   ├── stg_applications.sql
│   │   └── stg_interviews.sql
│   └── marts/                     # Final business logic view
│       └── dm_hiring_process.sql  
│
├── tests/
│   └── assert_interview_after_application.sql # Data Quality Check
│
├── analysis/
│   ├── monthly_active_pipeline.sql # Date spine pipeline analysis
│   └── cumulative_hires.sql        # Window function running totals
│
└── README.md