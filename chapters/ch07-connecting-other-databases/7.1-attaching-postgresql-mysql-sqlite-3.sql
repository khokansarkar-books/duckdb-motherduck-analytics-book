-- Mastering DuckDB and MotherDuck, Section 7.1 Attaching PostgreSQL, MySQL and SQLite
-- Listing 3 of 3 in this section, as printed in the book.
-- Needs: a PostgreSQL server.

CREATE SECRET seller_portal (
    TYPE postgres,
    HOST 'db.marigold.internal',
    DATABASE 'seller_portal',
    USER 'analyst'
    -- no password here: libpq reads it from PGPASSWORD or ~/.pgpass
);

ATTACH '' AS pg (TYPE postgres, SECRET seller_portal, READ_ONLY);
