from pathlib import Path
import pandas as pd

DATA_DIR = Path("data/raw")

EXPECTED_COLUMNS = {
    "categories": ["category_id", "category_name"],
    "customers": ["customer_id", "city", "signup_date"],
    "employees": ["employee_id", "store_id", "salary"],
    "order_items": ["order_item_id", "order_id", "product_id", "qty", "price"],
    "orders": ["order_id", "customer_id", "store_id", "order_date", "promotion_id"],
    "payments": ["payment_id", "order_id", "amount"],
    "products": ["product_id", "category_id", "supplier_id", "price"],
    "promotions": ["promotion_id", "discount"],
    "returns": ["return_id", "order_item_id", "refund"],
    "shipments": ["shipment_id", "order_id", "status"],
    "stores": ["store_id", "city"],
    "suppliers": ["supplier_id", "country"],
}


def validate_dataset():
    errors = []

    for table_name, expected_columns in EXPECTED_COLUMNS.items():
        csv_file = DATA_DIR / f"{table_name}.csv"

        if not csv_file.exists():
            errors.append(f"{table_name}: file not found")
            continue

        df = pd.read_csv(csv_file)

        if df.empty:
            errors.append(f"{table_name}: file is empty")

        actual_columns = df.columns.tolist()

        if actual_columns != expected_columns:
            errors.append(
                f"{table_name}: columns mismatch. "
                f"Expected {expected_columns}, got {actual_columns}"
            )

        print(f"Validated {table_name}: {len(df):,} rows")

    if errors:
        print("\nValidation failed:")
        for error in errors:
            print(f"- {error}")

        raise ValueError("Dataset validation failed.")

    print("\nAll datasets passed validation.")


if __name__ == "__main__":
    validate_dataset()