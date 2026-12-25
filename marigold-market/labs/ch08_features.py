"""Chapter 8 hands-on lab: seller features with DuckDB, Polars and the appender.

Mastering DuckDB and MotherDuck, January 2027 edition. Companion code, MIT licence.
Steps 2 to 5 of the lab, assembled into the features.py script the book builds.
Run from the work folder (python ../labs/ch08_features.py) or with run_all.py.
Needs: pip install duckdb polars pandas pyarrow
"""

# Step 2. Aggregate in DuckDB with the relational API.
import datetime
import duckdb
import polars as pl

con = duckdb.connect("marigold.duckdb")

daily = (
    con.table("orders_tbl")
       .aggregate(
           "seller_id, order_date, count(*) AS orders, sum(total_amount) AS revenue",
           "seller_id, order_date")
       .order("seller_id, order_date")
       .pl()
)
print(daily.shape)

# Step 3. Add a rolling feature in Polars.
features = daily.with_columns(
    pl.col("revenue").rolling_mean(window_size=7).over("seller_id").alias("revenue_7")
)

# Step 4. Store the features in DuckDB.
con.execute("CREATE OR REPLACE TABLE seller_daily_features AS FROM features")
con.sql("SUMMARIZE seller_daily_features").show()

# Step 5. Log the run with the appender.
con.execute("""
    CREATE TABLE IF NOT EXISTS feature_runs
        (run_at TIMESTAMP, feature_set VARCHAR, row_count BIGINT)
""")
with con.appender("feature_runs") as appender:
    appender.append_row(datetime.datetime.now(), "seller_daily_v1", features.height)

print(con.execute("SELECT * FROM feature_runs ORDER BY run_at DESC LIMIT 3").fetchall())
con.close()
