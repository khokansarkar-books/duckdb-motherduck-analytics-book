# Mastering DuckDB and MotherDuck, Section 8 Hands-on lab
# Listing 3 of 5 in this lab, as printed in the book.

features = daily.with_columns(
    pl.col("revenue").rolling_mean(window_size=7).over("seller_id").alias("revenue_7")
)
