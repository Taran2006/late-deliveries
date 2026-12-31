"""Save the order_types table as a CSV file for Power BI.

Run this from the project folder:
    python code/10_save_order_types.py
"""

import sqlite3

import pandas as pd

connection = sqlite3.connect("data/olist.db")
order_types = pd.read_sql_query("SELECT * FROM order_types", connection)
connection.close()

order_types.to_csv("data/order_types.csv", index=False)
print(f"order_types: {len(order_types):,} rows saved")
