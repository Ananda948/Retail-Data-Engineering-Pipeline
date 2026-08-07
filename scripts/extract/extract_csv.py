from pathlib import Path
import pandas as pd

DATA_DIR = Path("data/raw")


def extract_csv_files():

    total_files = 0

    for csv_file in sorted(DATA_DIR.glob("*.csv")):

        df = pd.read_csv(csv_file)

        print(
            f"Extracted {csv_file.name}: "
            f"{len(df):,} rows, "
            f"{len(df.columns)} columns"
        )

        total_files += 1

    print(f"Successfully extracted {total_files} files.")