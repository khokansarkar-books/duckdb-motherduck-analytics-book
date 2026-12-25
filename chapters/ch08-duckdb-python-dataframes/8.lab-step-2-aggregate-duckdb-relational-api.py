# Mastering DuckDB and MotherDuck, Section 8 Hands-on lab
# Listing 2 of 5 in this lab, as printed in the book.

import datetime
import duckdb
import polars as pl

con = duckdb.connect("marigold.duckdb")

daily = (
    con.table("orders_tbl")
       .aggregate(
           "seller_id, order_date, count(*) AS orders, sum(total_amount) AS revenue",
           "seller_id, order_date")
       .order("seller_id, order_date")
       .pl()
)
print(daily.shape)
