# Mastering DuckDB and MotherDuck, Section 2.4 DuckDB from Python and Node.js
# Listing 3 of 4 in this section, as printed in the book.

con = duckdb.connect("marigold.duckdb")
con.execute("CREATE TABLE IF NOT EXISTS sellers AS FROM 'sellers.csv'")
print(con.execute("SELECT count(*) FROM sellers").fetchone())
con.close()
