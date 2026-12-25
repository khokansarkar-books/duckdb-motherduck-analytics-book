-- Mastering DuckDB and MotherDuck, Section 7.1 Attaching PostgreSQL, MySQL and SQLite
-- Listing 1 of 3 in this section, as printed in the book.
-- Needs: a PostgreSQL server; a MySQL server.

-- PostgreSQL: a libpq connection string
ATTACH 'dbname=seller_portal host=db.marigold.internal user=analyst'
    AS pg (TYPE postgres, READ_ONLY);

-- MySQL: key=value connection parameters
ATTACH 'host=replica.carrier.example user=marigold database=shipping'
    AS my (TYPE mysql, READ_ONLY);

-- SQLite: a file path
ATTACH 'product_notes.sqlite' AS shop (TYPE sqlite);
