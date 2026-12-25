# Mastering DuckDB and MotherDuck, Section 8.4 Getting Python data in
# Listing 3 of 3 in this section, as printed in the book.

from duckdb.sqltypes import VARCHAR

def mask_email(email: str) -> str:
    name, _, domain = email.partition("@")
    return name[:2] + "***@" + domain

con.create_function("mask_email", mask_email, [VARCHAR], VARCHAR)
con.sql("SELECT mask_email('priya.sharma@example.com')").show()
