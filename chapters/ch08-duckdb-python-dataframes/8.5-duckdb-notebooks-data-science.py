# Mastering DuckDB and MotherDuck, Section 8.5 DuckDB in notebooks and data science
# Listing 1 of 1 in this section, as printed in the book.

import duckdb
import matplotlib.pyplot as plt

con = duckdb.connect("marigold.duckdb", read_only=True)

daily = con.sql("""
    SELECT order_date, sum(total_amount) AS revenue
    FROM orders_tbl
    GROUP BY ALL
    ORDER BY order_date
""").df()

daily.plot(x="order_date", y="revenue", figsize=(10, 4))
plt.show()
