# Mastering DuckDB and MotherDuck, Section 16.3 BI tools through the Postgres endpoint and drivers
# Listing 1 of 1 in this section, as printed in the book.
# Needs: a MotherDuck account; a PostgreSQL server.

PGPASSWORD=$motherduck_token psql \
  -h pg.us-east-1-aws.motherduck.com -p 5432 -U postgres \
  "dbname=marigold_cloud sslmode=verify-full sslrootcert=system"
