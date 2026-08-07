from pathlib import Path
import pandas as pd

DATA_DIR = Path("data/raw")

for csv_file in sorted(DATA_DIR.glob("*.csv")):
    print("=" * 80)
    print(f"File: {csv_file.name}")

    df = pd.read_csv(csv_file)

    print(f"Rows    : {len(df):,}")
    print(f"Columns : {len(df.columns)}")

    print("\nColumns:")
    print(df.columns.tolist())

    print("\nFirst 5 rows:")
    print(df.head())

    print("\n")