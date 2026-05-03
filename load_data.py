
import os
import sqlite3
import pandas as pd

DB = "olist.db"
DATA = "data"

FILES = {
"olist_customers_dataset.csv":"customers",
"olist_geolocation_dataset.csv":"geolocation",
"olist_order_items_dataset.csv":"order_items",
"olist_order_payments_dataset.csv":"order_payments",
"olist_order_reviews_dataset.csv":"order_reviews",
"olist_orders_dataset.csv":"orders",
"olist_products_dataset.csv":"products",
"olist_sellers_dataset.csv":"sellers",
"product_category_name_translation.csv":"category_translation"
}

if os.path.exists(DB):
    os.remove(DB)

conn = sqlite3.connect(DB)

for f,t in FILES.items():
    path = os.path.join(DATA,f)
    if not os.path.exists(path):
        print("Missing:", f)
        continue
    df = pd.read_csv(path)
    df.to_sql(t, conn, if_exists="replace", index=False)
    print("Loaded:", t)

print("Database ready")
