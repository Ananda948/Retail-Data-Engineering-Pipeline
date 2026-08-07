from pathlib import Path
import os

from dotenv import load_dotenv
from minio import Minio

load_dotenv()

DATA_DIR = Path("data/raw")

client = Minio(
    os.getenv("MINIO_ENDPOINT"),
    access_key=os.getenv("MINIO_ACCESS_KEY"),
    secret_key=os.getenv("MINIO_SECRET_KEY"),
    secure=False,
)

bucket_name = os.getenv("MINIO_BUCKET")


def upload_to_minio():

    if not client.bucket_exists(bucket_name):
        client.make_bucket(bucket_name)

    for file in sorted(DATA_DIR.glob("*.csv")):

        print(f"Uploading {file.name}...")

        client.fput_object(
            bucket_name=bucket_name,
            object_name=file.name,
            file_path=str(file),
            content_type="text/csv",
        )

        print(f"✓ {file.name}")

    print("\nUpload selesai.")


if __name__ == "__main__":
    upload_to_minio()