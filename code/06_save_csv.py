"""Save the late_orders table as a CSV file.

Run this from the project folder:
    python code/06_save_csv.py
"""

import sqlite3

import pandas as pd

connection = sqlite3.connect("data/olist.db")
late_orders = pd.read_sql_query("SELECT * FROM late_orders", connection)
connection.close()

late_orders.to_csv("data/late_orders.csv", index=False)
print(f"late_orders: {len(late_orders):,} rows saved")
