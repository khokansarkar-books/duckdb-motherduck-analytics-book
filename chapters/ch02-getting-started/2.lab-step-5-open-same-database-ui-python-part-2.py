# Mastering DuckDB and MotherDuck, Section 2 Hands-on lab
# Listing 7 of 7 in this lab, as printed in the book.

import duckdb

con = duckdb.connect("marigold.duckdb", read_only=True)
df = con.sql("SELECT country, count(*) AS sellers FROM sellers GROUP BY ALL").df()
print(df)
con.close()
