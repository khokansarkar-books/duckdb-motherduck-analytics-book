# Mastering DuckDB and MotherDuck, Section 2.4 DuckDB from Python and Node.js
# Listing 1 of 4 in this section, as printed in the book.

import duckdb

duckdb.sql("SELECT 42 AS answer").show()
