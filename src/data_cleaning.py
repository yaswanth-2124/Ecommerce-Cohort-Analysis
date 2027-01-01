
import pandas as pd
from pathlib import Path

# Project directory
BASE_DIR = Path(__file__).resolve().parent.parent

# Input and output files
INPUT_FILE = BASE_DIR / "data" / "raw" / "online_retail.xlsx"
OUTPUT_DIR = BASE_DIR / "data" / "processed"
OUTPUT_FILE = OUTPUT_DIR / "online_retail_cleaned.csv"

OUTPUT_DIR.mkdir(parents=True, exist_ok=True)

# Load the dataset
print("Loading dataset...")

df = pd.read_excel(INPUT_FILE)

print("Original shape:", df.shape)
print("\nFirst five rows:")
print(df.head())

# Clean column names
df.columns = df.columns.str.strip().str.replace(" ", "_")

# Remove duplicate rows
df = df.drop_duplicates()

# Remove rows without essential information
df = df.dropna(
    subset=["InvoiceNo", "StockCode", "Description",
            "Quantity", "InvoiceDate", "UnitPrice", "CustomerID"]
)

# Remove cancelled invoices
df = df[
    ~df["InvoiceNo"].astype(str).str.startswith("C")
]

# Keep valid sales transactions
df = df[
    (df["Quantity"] > 0) &
    (df["UnitPrice"] > 0)
].copy()

# Convert data types
df["InvoiceDate"] = pd.to_datetime(df["InvoiceDate"])
df["CustomerID"] = df["CustomerID"].astype(int)

# Calculate revenue
df["Revenue"] = df["Quantity"] * df["UnitPrice"]

# Save cleaned dataset
df.to_csv(OUTPUT_FILE, index=False)

print("\nCleaning completed successfully!")
print("Cleaned shape:", df.shape)
print("Total revenue:", round(df["Revenue"].sum(), 2))
print("Unique customers:", df["CustomerID"].nunique())
print("Saved to:", OUTPUT_FILE)