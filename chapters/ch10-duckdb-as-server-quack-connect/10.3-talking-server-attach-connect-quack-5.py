# Mastering DuckDB and MotherDuck, Section 10.3 Talking to a server: ATTACH, CONNECT and quack_query
# Listing 5 of 5 in this section, as printed in the book.
# Needs: the quack extension (a DuckDB Quack server).

import duckdb

con = duckdb.connect()
con.execute("ATTACH 'quack:localhost' AS mg (TOKEN 'marigold-lab')")
con.execute("CONNECT mg")
df = con.sql("FROM marts.fct_daily_sales ORDER BY revenue DESC LIMIT 10").df()
