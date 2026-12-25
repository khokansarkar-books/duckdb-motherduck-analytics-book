"""Chapter 2 hands-on lab, step 5: the same database from Python.

Run from the work folder after the Chapter 2 lab: python ../labs/ch02_read_from_python.py
"""
import duckdb

con = duckdb.connect("marigold.duckdb", read_only=True)
df = con.sql("SELECT country, count(*) AS sellers FROM sellers GROUP BY ALL").df()
print(df)
con.close()
