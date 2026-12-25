# Mastering DuckDB and MotherDuck, Section 8 Hands-on lab
# Listing 5 of 5 in this lab, as printed in the book.

con.execute("""
    CREATE TABLE IF NOT EXISTS feature_runs
        (run_at TIMESTAMP, feature_set VARCHAR, row_count BIGINT)
""")
with con.appender("feature_runs") as appender:
    appender.append_row(datetime.datetime.now(), "seller_daily_v1", features.height)

print(con.execute("SELECT * FROM feature_runs ORDER BY run_at DESC LIMIT 3").fetchall())
con.close()
