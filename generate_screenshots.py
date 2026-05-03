
import sqlite3
import pandas as pd
import matplotlib.pyplot as plt
from pathlib import Path
import seaborn as sns
sns.set_theme()
Path("screenshots").mkdir(exist_ok=True)

conn = sqlite3.connect("olist.db")

df = pd.read_sql("""
SELECT strftime('%Y-%m', order_purchase_timestamp) m,
SUM(payment_value) r
FROM orders o
JOIN order_payments p USING(order_id)
GROUP BY m
""", conn)

plt.figure(figsize=(10,5))
plt.plot(df["m"], df["r"])
plt.xticks(rotation=45)
plt.title("Revenue Trend")
plt.savefig("screenshots/revenue.png")
plt.close()

print("Screenshots generated")
