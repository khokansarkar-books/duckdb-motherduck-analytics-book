# Mastering DuckDB and MotherDuck, Section 8 Hands-on lab
# Listing 4 of 5 in this lab, as printed in the book.

con.execute("CREATE OR REPLACE TABLE seller_daily_features AS FROM features")
con.sql("SUMMARIZE seller_daily_features").show()
