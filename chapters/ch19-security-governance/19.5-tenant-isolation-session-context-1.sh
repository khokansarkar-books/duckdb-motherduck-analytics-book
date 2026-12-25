# Mastering DuckDB and MotherDuck, Section 19.5 Tenant isolation with session context
# Listing 1 of 2 in this section, as printed in the book.
# Needs: a MotherDuck account.

duckdb 'md:?session_context.seller_id=42'
