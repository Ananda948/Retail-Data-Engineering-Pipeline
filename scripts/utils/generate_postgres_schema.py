from pathlib import Path
import pandas as pd

RAW_DATA_PATH = Path("data/raw")
OUTPUT_SQL = Path("sql/03_create_tables.sql")

TYPE_MAPPING = {
    "int64": "INTEGER",
    "float64": "DOUBLE PRECISION",
    "object": "TEXT",
    "bool": "BOOLEAN",
    "datetime64[ns]": "TIMESTAMP"
}


def map_dtype(dtype):
    return TYPE_MAPPING.get(str(dtype), "TEXT")


with open(OUTPUT_SQL, "w", encoding="utf-8") as f:

    f.write("-- Auto Generated\n\n")

    for csv_file in sorted(RAW_DATA_PATH.glob("*.csv")):

        table_name = csv_file.stem

        df = pd.read_csv(csv_file, nrows=100)

        f.write(f"CREATE TABLE raw.{table_name} (\n")

        columns = []

        for col, dtype in df.dtypes.items():

            sql_type = map_dtype(dtype)

            columns.append(f"    {col} {sql_type}")

        f.write(",\n".join(columns))

        f.write("\n);\n\n")

print("SQL berhasil dibuat.")
print(f"Output: {OUTPUT_SQL}")