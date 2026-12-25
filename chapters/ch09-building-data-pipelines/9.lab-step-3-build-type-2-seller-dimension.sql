-- Mastering DuckDB and MotherDuck, Section 9 Hands-on lab
-- Listing 3 of 8 in this lab, as printed in the book.

SET VARIABLE load_date = DATE '2026-01-01';

CREATE TABLE IF NOT EXISTS marts.dim_sellers (
    seller_id INTEGER, seller_name VARCHAR, country VARCHAR,
    valid_from DATE, valid_to DATE, is_current BOOLEAN
);

INSERT INTO marts.dim_sellers
SELECT seller_id, seller_name, country, getvariable('load_date'), NULL, true
FROM staging.sellers
WHERE seller_id NOT IN (SELECT seller_id FROM marts.dim_sellers);
