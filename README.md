# Retail Data Engineering Pipeline

> End-to-end modern data engineering pipeline built with Apache Airflow, MinIO, PostgreSQL, Databricks, and dbt using the Medallion Architecture (Bronze → Silver → Gold).

![Python](https://img.shields.io/badge/Python-3.12-blue)
![Airflow](https://img.shields.io/badge/Airflow-3.3.0-red)
![dbt](https://img.shields.io/badge/dbt-1.12-orange)
![Databricks](https://img.shields.io/badge/Databricks-Lakehouse-red)
![License](https://img.shields.io/badge/License-MIT-green)

---

# Table of Contents

- Project Overview
- Architecture
- Technology Stack
- Project Structure
- Dataset
- Pipeline Workflow
- Medallion Architecture
- Airflow Pipeline
- dbt Lineage
- Data Models
- Data Quality
- Results
- Installation
- How to Run
- Repository Structure
- Future Improvements
- License

---

# Project Overview

Brief explanation of the project.

Describe:

- Business problem
- Goal
- Solution
- Technologies used

---

# Architecture

Insert architecture diagram.

![Architecture](docs/architecture/architecture.png)

---

# Technology Stack

| Category | Technology |
|----------|------------|
| Programming | Python |
| Orchestration | Apache Airflow |
| Object Storage | MinIO |
| Database | PostgreSQL |
| Lakehouse | Databricks |
| Transformation | dbt |
| SQL Engine | Databricks SQL |
| Version Control | Git |
| Containerization | Docker |

---

# Project Structure

```text
retail-data-engineering-pipeline/
│
├── airflow/
├── dbt/
├── scripts/
├── docs/
├── data/
├── requirements.txt
├── .env.example
├── README.md
└── LICENSE
```

---

# Dataset

https://www.kaggle.com/datasets/datarspectrum/retail-data-warehouse-12-table-1m-rows-dataset?resource=download

Example:

- Retail Sales Dataset
- 12 CSV files
- Customer
- Orders
- Products
- Payments
- Shipments
- Returns

---

# Pipeline Workflow

```text
CSV Files
     │
     ▼
Apache Airflow
     │
     ▼
MinIO
     │
     ▼
PostgreSQL
     │
     ▼
Databricks Bronze
     │
     ▼
dbt Silver
     │
     ▼
dbt Gold
```

---

# Medallion Architecture

## Bronze Layer

Raw data

| Table |
|------|
| categories |
| customers |
| employees |
| order_items |
| orders |
| payments |
| products |
| promotions |
| returns |
| shipments |
| stores |
| suppliers |

---

## Silver Layer

Cleaned & standardized data

| Table |
|------|
| stg_categories |
| stg_customers |
| stg_employees |
| stg_order_items |
| stg_orders |
| stg_payments |
| stg_products |
| stg_promotions |
| stg_returns |
| stg_shipments |
| stg_stores |
| stg_suppliers |

---

## Gold Layer

### Dimension Tables

- dim_customers
- dim_products
- dim_stores
- dim_promotions
- dim_date

### Fact Tables

- fact_sales
- fact_payments
- fact_returns
- fact_shipments

---

## Airflow Pipeline
### Airflow DAG

![Airflow DAG](docs/airflow/airflow-dag.png)

### Airflow Execution

![Airflow Grid](docs/airflow/airflow-grid.png)

---

# dbt Lineage

Screenshot

![dbt Lineage](docs/dbt/dbt-lineage.png)

Explain:

- Sources
- Staging Models
- Gold Models

---

# Data Models

### Star Schema

Insert ERD

![ERD](docs/architecture/star-schema.png)

Explain relationships.

---

# Data Quality

Implemented using dbt tests.

- Unique
- Not Null
- Source Validation

---

# Results

Example:

- Automated ETL Pipeline
- Modern Lakehouse Architecture
- Bronze → Silver → Gold
- Analytics-ready Gold Layer
- dbt Lineage Documentation

---

# Installation

Clone repository

```bash
git clone https://github.com/Ananda948/retail-data-engineering-pipeline.git
```

Create virtual environment

```bash
python -m venv .venv
```

Activate

Linux

```bash
source .venv/bin/activate
```

Windows

```powershell
.venv\Scripts\activate
```

Install dependencies

```bash
pip install -r requirements.txt
```

---

# How to Run

## 1. Start Airflow

```bash
airflow standalone
```

---

## 2. Run ETL

```bash
python scripts/...
```

---

## 3. Upload to MinIO

```bash
python -m scripts.load.upload_to_minio
```

---

## 4. Load Bronze

The Bronze layer stores raw retail data in Databricks with minimal transformation.

Because this project uses Databricks SQL Warehouse, the raw CSV files are first uploaded to a Unity Catalog Volume and then loaded into Delta tables using the `read_files()` SQL function.

### Upload Raw Files to Databricks Volume

Create a volume under:

```text
Catalog : workspace
Schema  : retail_bronze
Volume  : raw_files

---

## 5. Run dbt

```bash
dbt run
```

---

## 6. Run Tests

```bash
dbt test
```

---

## 7. Generate Documentation

```bash
dbt docs generate
```

---

# Future Improvements

- Incremental dbt Models
- Snapshots
- CI/CD
- Great Expectations
- Kafka Streaming
- Spark Processing

---

# License

MIT License

---

# Author

Ananda Prasetya
