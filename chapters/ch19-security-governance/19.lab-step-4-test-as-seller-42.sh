# Mastering DuckDB and MotherDuck, Section 19 Hands-on lab
# Listing 3 of 4 in this lab, as printed in the book.
# Needs: a MotherDuck account.
# Replace the <placeholders> with your own values before running.

export motherduck_token='<seller_portal_app token>'
duckdb 'md:?session_context.seller_id=42'
