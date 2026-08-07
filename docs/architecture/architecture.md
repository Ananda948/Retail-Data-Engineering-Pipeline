# Retail Data Engineering Architecture

## Data Source

- Kaggle Retail Data Warehouse Dataset
  https://www.kaggle.com/datasets/datarspectrum/retail-data-warehouse-12-table-1m-rows-dataset?resource=download

## Raw Layer

Storage:
- MinIO

Purpose:
- Store original CSV files
- Immutable
- Recovery source

---

## Bronze Layer

Storage:
- Databricks Delta Tables

Purpose:
- Raw ingestion
- Minimal validation
- Metadata ingestion

---

## Silver Layer

Transformation:
- dbt staging models

Purpose:
- Clean data
- Standardize schema
- Cast data types
- Remove duplicates
- Business-ready tables

---

## Gold Layer

Transformation:
- dbt marts

Contains:
- Dimension Tables
- Fact Tables

Purpose:
- Reporting
- Dashboard
- Analytics

---

## Architecture

                           +----------------+
                           | Kaggle Dataset |
                           +-------+--------+
                                   |
                                   ▼
                           Apache Airflow
                                   |
                +------------------+------------------+
                |                                     |
                ▼                                     ▼
        MinIO (Object Storage)                PostgreSQL (raw)
                |
                ▼
        Apache Spark
                |
         Bronze Layer (Parquet)
                |
                ▼
         Silver Layer
                |
                ▼
          Gold Layer
                |
                ▼
              dbt
                |
                ▼
            Power BI