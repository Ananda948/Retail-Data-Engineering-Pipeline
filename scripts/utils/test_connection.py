from sqlalchemy import text
from scripts.database.connection import engine

try:
    with engine.connect() as conn:
        result = conn.execute(text("SELECT current_database(), current_user, version();"))
        row = result.fetchone()

        print("Connected successfully!")
        print(f"Database : {row[0]}")
        print(f"User     : {row[1]}")
        print(f"Version  : {row[2]}")

except Exception as e:
    print("Connection failed.")
    print(e)