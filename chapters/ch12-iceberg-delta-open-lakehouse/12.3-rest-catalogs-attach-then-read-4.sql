-- Mastering DuckDB and MotherDuck, Section 12.3 REST catalogs: attach, then read and write
-- Listing 4 of 4 in this section, as printed in the book.
-- MotherDuck SQL: run it in a session connected to MotherDuck.
-- Needs: a MotherDuck account; the iceberg extension.
-- Replace the <placeholders> with your own values before running.

CREATE SECRET partner_iceberg IN MOTHERDUCK (
    TYPE iceberg,
    CLIENT_ID '...', CLIENT_SECRET '...', OAUTH2_SERVER_URI '...'
);

CREATE DATABASE partner_lake (
    TYPE iceberg,
    "secret" partner_iceberg,
    endpoint '<catalog URL>',
    warehouse '<warehouse>',
    default_schema 'finance'
);
