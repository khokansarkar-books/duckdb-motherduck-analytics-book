# Mastering DuckDB and MotherDuck, Section 2.6 Agent mode for AI coding assistants
# Listing 1 of 1 in this section, as printed in the book.
# Shell commands as printed. Type each command without the leading "$ ".

$ duckdb -agent -c "SELECT 42 AS answer;"      # force on
$ duckdb -no-agent -c "SELECT 42 AS answer;"   # force off
$ DUCKDB_AGENT_MODE=1 duckdb marigold.duckdb   # force on through the environment
