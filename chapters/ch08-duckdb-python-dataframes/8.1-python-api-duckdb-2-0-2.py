# Mastering DuckDB and MotherDuck, Section 8.1 The Python API in DuckDB 2.0
# Listing 2 of 2 in this section, as printed in the book.

revenue = con.sql("SELECT seller_id, sum(total_amount) AS revenue FROM orders_tbl GROUP BY ALL")
df = revenue.df()

con.execute("CREATE TABLE IF NOT EXISTS audit_log (ts TIMESTAMP, msg VARCHAR)")
con.execute("INSERT INTO audit_log VALUES (now(), ?)", ["daily refresh"])
n = con.execute("SELECT count(*) FROM orders_tbl WHERE seller_id = $1", [7]).fetchall()[0][0]
