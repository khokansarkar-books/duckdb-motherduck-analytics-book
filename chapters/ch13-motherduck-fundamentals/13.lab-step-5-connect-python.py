# Mastering DuckDB and MotherDuck, Section 13 Hands-on lab
# Listing 5 of 5 in this lab, as printed in the book.
# Needs: a MotherDuck account.

import duckdb

con = duckdb.connect('md:marigold_cloud')
top = con.sql('''
    SELECT seller_id, sum(revenue) AS revenue
    FROM marts.fct_daily_sales
    GROUP BY ALL ORDER BY revenue DESC LIMIT 10
''').df()
print(top)
