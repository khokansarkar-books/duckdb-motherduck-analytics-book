# Mastering DuckDB and MotherDuck, Section 13.3 Connecting with md:
# Listing 3 of 4 in this section, as printed in the book.
# Needs: a MotherDuck account.

import duckdb

con = duckdb.connect('md:marigold_cloud')        # token read from motherduck_token
con.sql('FROM fct_daily_sales ORDER BY revenue DESC LIMIT 5').show()
