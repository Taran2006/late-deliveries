"""Load the nine Olist CSV files into one SQLite database.

Run this from the project folder:
    python code/01_load_tables.py
"""

import sqlite3

import pandas as pd

DATA_FOLDER = "data/original/"
DATABASE_FILE = "data/olist.db"

# Each table name, and the file it comes from.
# Locations is by far the biggest file, so it goes last.
FILES = {
    "orders": "olist_orders_dataset.csv",
    "items": "olist_order_items_dataset.csv",
    "payments": "olist_order_payments_dataset.csv",
    "reviews": "olist_order_reviews_dataset.csv",
    "customers": "olist_customers_dataset.csv",
    "sellers": "olist_sellers_dataset.csv",
    "products": "olist_products_dataset.csv",
    "categories": "product_category_name_translation.csv",
    "locations": "olist_geolocation_dataset.csv",
}

# Read zip codes as text, so 01151 keeps its first zero.
ZIP_CODES_AS_TEXT = {
    "customer_zip_code_prefix": str,
    "seller_zip_code_prefix": str,
    "geolocation_zip_code_prefix": str,
}

connection = sqlite3.connect(DATABASE_FILE)

for table_name in FILES:
    file_name = FILES[table_name]
    table = pd.read_csv(DATA_FOLDER + file_name, dtype=ZIP_CODES_AS_TEXT)
    table.to_sql(table_name, connection, index=False, if_exists="replace")
    print(f"{table_name}: {len(table):,} rows")

connection.close()
