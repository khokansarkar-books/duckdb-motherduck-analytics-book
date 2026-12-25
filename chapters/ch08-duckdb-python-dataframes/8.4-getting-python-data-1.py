# Mastering DuckDB and MotherDuck, Section 8.4 Getting Python data in
# Listing 1 of 3 in this section, as printed in the book.

con.execute("CREATE OR REPLACE TABLE reviews AS FROM reviews_pd")
con.execute("INSERT INTO reviews SELECT * FROM new_reviews_pd")
