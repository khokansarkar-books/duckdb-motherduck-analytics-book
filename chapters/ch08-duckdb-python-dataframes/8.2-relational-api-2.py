# Mastering DuckDB and MotherDuck, Section 8.2 The relational API
# Listing 2 of 2 in this section, as printed in the book.

december = rel.filter("month = 12")
con.sql("SELECT count(DISTINCT seller_id) FROM december").show()
