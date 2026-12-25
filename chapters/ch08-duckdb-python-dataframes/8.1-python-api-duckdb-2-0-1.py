# Mastering DuckDB and MotherDuck, Section 8.1 The Python API in DuckDB 2.0
# Listing 1 of 2 in this section, as printed in the book.

import duckdb

duckdb.sql("SELECT 42").show()                 # default in-memory connection

con = duckdb.connect("marigold.duckdb")          # a file database
# ro = duckdb.connect("marigold.duckdb", read_only=True)   # in a separate process
mem = duckdb.connect()                           # a new in-memory database
