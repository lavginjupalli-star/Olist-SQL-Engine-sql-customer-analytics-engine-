
import sqlite3, os

conn = sqlite3.connect("olist.db")

for f in sorted(os.listdir("sql")):
    if f.endswith(".sql"):
        print("Running:", f)
        with open("sql/"+f) as file:
            conn.executescript(file.read())

print("All analyses complete")
