# Mastering DuckDB and MotherDuck, Section 2.2 The DuckDB CLI
# Listing 5 of 6 in this section, as printed in the book.
# Shell commands as printed. Type each command without the leading "$ ".

$ duckdb -c "SELECT count(*) FROM 'orders.parquet';"
$ duckdb marigold.duckdb -csv -c "FROM sellers" > sellers.csv
