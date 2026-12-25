# Mastering DuckDB and MotherDuck, Section 8.2 The relational API
# Listing 1 of 2 in this section, as printed in the book.

rel = con.read_parquet("orders_lake/**/*.parquet", hive_partitioning=True)

top_sellers = (
    rel.filter("month = 12")
       .aggregate("seller_id, sum(total_amount) AS revenue", "seller_id")
       .order("revenue DESC")
       .limit(10)
)

top_sellers.pl()      # runs now and returns a Polars DataFrame
