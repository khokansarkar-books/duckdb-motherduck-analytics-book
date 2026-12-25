-- Mastering DuckDB and MotherDuck, Section 12 Hands-on lab
-- Listing 4 of 6 in this lab, as printed in the book.
-- Needs: the iceberg extension.
-- Replace the <placeholders> with your own values before running.

CREATE SECRET r2_catalog (TYPE iceberg, TOKEN '<your API token>');
ATTACH '<your warehouse name>' AS lakecat (TYPE iceberg, URI '<your catalog URI>');
CREATE SCHEMA IF NOT EXISTS lakecat.marigold;
