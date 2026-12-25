# Mastering DuckDB and MotherDuck, Section 16 Hands-on lab
# Listing 2 of 2 in this lab, as printed in the book.
# Needs: a MotherDuck account; a PostgreSQL server.

PGPASSWORD=$motherduck_token psql \
  -h pg.us-east-1-aws.motherduck.com -p 5432 -U postgres \
  "dbname=marigold_cloud sslmode=verify-full sslrootcert=system" \
  -c "SELECT country, sum(revenue) AS revenue FROM marts.v_seller_daily GROUP BY ALL"
