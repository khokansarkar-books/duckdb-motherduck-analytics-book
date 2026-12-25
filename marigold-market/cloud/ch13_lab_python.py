"""Chapter 13 hands-on lab: Step 5. Connect from Python.

Mastering DuckDB and MotherDuck, January 2027 edition. Companion code, MIT licence.
Needs a MotherDuck account; set the motherduck_token environment variable first.
Not tested by run_all.py.
"""
import duckdb

con = duckdb.connect('md:marigold_cloud')
top = con.sql('''
    SELECT seller_id, sum(revenue) AS revenue
    FROM marts.fct_daily_sales
    GROUP BY ALL ORDER BY revenue DESC LIMIT 10
''').df()
print(top)
