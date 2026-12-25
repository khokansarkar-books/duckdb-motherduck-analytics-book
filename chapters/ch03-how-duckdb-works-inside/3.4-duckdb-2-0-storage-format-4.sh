# Mastering DuckDB and MotherDuck, Section 3.4 The DuckDB 2.0 storage format
# Listing 4 of 4 in this section, as printed in the book.
# Shell commands as printed. Type each command without the leading "$ ".

$ /path/to/duckdb-1.5 marigold_old.duckdb -c "EXPORT DATABASE 'export_dir'"
$ duckdb marigold_new.duckdb -c "IMPORT DATABASE 'export_dir'"
