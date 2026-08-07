import sys

sys.path.insert(0, "/home/nans/retail-data-engineering")

from airflow import DAG
from airflow.providers.standard.operators.python import PythonOperator
from datetime import datetime

from scripts.extract.extract_csv import extract_csv_files
from scripts.utils.validate_dataset import validate_dataset
from scripts.load.load_to_postgres import load_to_postgres
from scripts.load.upload_to_minio import upload_to_minio


with DAG(
    dag_id="retail_ingestion_pipeline",
    start_date=datetime(2026, 8, 8),
    schedule=None,
    catchup=False,
    tags=["retail", "etl"],
) as dag:

    extract_task = PythonOperator(
        task_id="extract_csv",
        python_callable=extract_csv_files,
    )

    validate_task = PythonOperator(
        task_id="validate_dataset",
        python_callable=validate_dataset,
    )

    load_task = PythonOperator(
        task_id="load_to_postgres",
        python_callable=load_to_postgres,
    )

    upload_task = PythonOperator(
    task_id="upload_to_minio",
    python_callable=upload_to_minio,
    )

    extract_task >> validate_task >> upload_task >> load_task