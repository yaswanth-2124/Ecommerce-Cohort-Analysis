
import pandas as pd
import sqlite3
from pathlib import Path

# Project directory
BASE_DIR = Path(__file__).resolve().parent.parent

# File paths
CSV_FILE = BASE_DIR / "data" / "processed" / "online_retail_cleaned.csv"
DB_FILE = BASE_DIR / "ecommerce.db"

# Load cleaned dataset
print("Loading cleaned dataset...")

df = pd.read_csv(CSV_FILE)

# Connect to SQLite database
conn = sqlite3.connect(DB_FILE)

# Import CSV into SQL table
df.to_sql(
    "online_retail_cleaned",
    conn,
    if_exists="replace",
    index=False
)

# Verify imported data
cursor = conn.cursor()

cursor.execute("SELECT COUNT(*) FROM online_retail_cleaned")

total_rows = cursor.fetchone()[0]

print("Database created successfully!")
print("Total records imported:", total_rows)
print("Database location:", DB_FILE)
conn.close()