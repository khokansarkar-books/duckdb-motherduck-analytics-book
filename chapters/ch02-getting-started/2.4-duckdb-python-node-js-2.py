# Mastering DuckDB and MotherDuck, Section 2.4 DuckDB from Python and Node.js
# Listing 2 of 4 in this section, as printed in the book.

rel = duckdb.sql("FROM 'orders.parquet' WHERE total_amount > 90")

rel.show()          # print a preview
df = rel.df()       # pandas DataFrame
pl_df = rel.pl()    # Polars DataFrame
tbl = rel.to_arrow_table()  # Apache Arrow table
rows = rel.fetchall()  # list of Python tuples
