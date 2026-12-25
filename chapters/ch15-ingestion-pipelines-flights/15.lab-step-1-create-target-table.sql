-- Mastering DuckDB and MotherDuck, Section 15 Hands-on lab
-- Listing 1 of 6 in this lab, as printed in the book.
-- Needs: a MotherDuck account.

CREATE SCHEMA IF NOT EXISTS marigold_cloud.raw;
CREATE TABLE IF NOT EXISTS marigold_cloud.raw.fx_rates (
    rate_date DATE, base VARCHAR, currency VARCHAR, rate DECIMAL(12, 6),
    loaded_at TIMESTAMP DEFAULT now()
);
