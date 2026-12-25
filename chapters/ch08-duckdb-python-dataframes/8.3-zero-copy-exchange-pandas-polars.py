# Mastering DuckDB and MotherDuck, Section 8.3 Zero-copy exchange with pandas, Polars and Arrow
# Listing 1 of 1 in this section, as printed in the book.

import pandas as pd
import polars as pl

reviews_pd = pd.read_csv("reviews.csv")
sellers_pl = pl.read_parquet("sellers.parquet")

con.sql("""
    SELECT s.country, avg(r.stars) AS avg_stars
    FROM reviews_pd AS r
    JOIN sellers_pl AS s USING (seller_id)
    GROUP BY ALL
""").show()
