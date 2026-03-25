Raw SQL → Clean SQL ETL Pipeline
Mini Data Warehouse Project | SQL Server · Python · pyodbc
Overview

End-to-end ETL pipeline that ingests messy employee data, cleans and standardises it, and produces an analytics-ready table. Automates the workflow with Python, simulating a real-world data engineering process.

Business Problem

Raw employee data often has inconsistent casing, missing salaries, and NULL departments/cities. This pipeline transforms such data into a clean, standardised format suitable for reporting and analysis.

Tech Stack
Tool	Purpose
SQL Server 2022	Database engine
SSMS 22	Query development
Python 3.x	Pipeline orchestration
pyodbc	SQL Server connection
Git + GitHub	Version control

Architecture

Flow: Raw Data → Raw Layer → Transformation → Clean Layer → Analytics → Python Orchestration

Raw layer preserves original data
Transformation layer standardises names, handles NULLs, and normalises casing
Clean layer is ready for analytics queries
Python script automates execution

Repository Structure
sql-to-sql-pipeline/
├── raw_tables.sql     ← Creates raw_employees + inserts dirty data
├── transform.sql      ← Cleans data, applies transformations
├── analytics.sql      ← Business reporting queries
├── run_pipeline.py    ← Automates full pipeline
└── README.md          ← Project documentation

Data Quality Issues
Column	Issue	Fix
name	Mixed casing	ProperCase standardisation
department	Mixed/NULL	Lowercase + default 'unknown'
salary	NULL	Imputed with average
city	Mixed/NULL	Lowercase + default 'unknown'

Analytics Focus
Employee distribution by city
Salary summary by department
Highest-paid employee
Track original vs imputed salaries

Python Orchestration

Automates SQL execution via pyodbc, runs raw + transform SQL files, and reports clean table row count and runtime. Handles errors and batch GO statements.

How to Run This Project
Prerequisites
SQL Server 2022 (Developer/Express)
SSMS 22
Python 3.x
pyodbc (pip install pyodbc)
ODBC Driver 17 or 18 for SQL Server

Step 1 — Clone Repository
git clone https://github.com/Aypaul95/Sql-to-Sql-pipeline-project.git
cd sql-to-sql-pipeline

Step 2 — Create Database in SSMS
CREATE DATABASE HRPipelineDB;
GO
USE HRPipelineDB;
GO

Step 3 — Run Pipeline Manually (Optional)

Execute in order: raw_tables.sql → transformation.sql → analytics.sql

Step 4 — Run Full Pipeline with Python
python pipeline.py

Expected output: Clean employee data loaded and row count displayed.

Key Skills Demonstrated
SQL Server DDL & data cleaning
Custom scalar function for name standardisation
ETL pattern: Raw → Transform → Clean
NULL handling & imputation
Audit columns for lineage
Analytics queries & reporting
Python automation & orchestration
Data quality documentation
Version control with Git/GitHub


About

Built by Segun to showcase reproducible ETL concepts for Data Engineer portfolios.