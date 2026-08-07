from pathlib import Path
import pandas as pd
from scripts.database.connection import engine

DATA_DIR = Path("data/raw")


def load_to_postgres():
    for csv_file in sorted(DATA_DIR.glob("*.csv")):
        table_name = csv_file.stem

        print(f"Loading {csv_file.name} -> raw.{table_name}")

        df = pd.read_csv(csv_file)

        df.to_sql(
            name=table_name,
            con=engine,
            schema="raw",
            if_exists="replace",
            index=False,
            chunksize=5000,
            method="multi",
        )

        print(f"Done: {table_name} ({len(df):,} rows)")

    print("All CSV files loaded successfully.")


if __name__ == "__main__":
    load_to_postgres()