-- Mastering DuckDB and MotherDuck, Section 14.1 Native storage and DuckLake
-- Listing 1 of 1 in this section, as printed in the book.
-- MotherDuck SQL: run it in a session connected to MotherDuck.
-- Needs: a MotherDuck account; cloud object storage and credentials; the ducklake extension.

-- Fully managed
CREATE DATABASE marigold_events (TYPE DUCKLAKE);

-- Bring your own bucket
CREATE SECRET marigold_s3 IN MOTHERDUCK (
    TYPE s3, PROVIDER credential_chain, SCOPE 's3://marigold-lake/events/'
);
CREATE DATABASE marigold_events (TYPE DUCKLAKE, DATA_PATH 's3://marigold-lake/events/');
