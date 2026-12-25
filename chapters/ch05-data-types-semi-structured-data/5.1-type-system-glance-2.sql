-- Mastering DuckDB and MotherDuck, Section 5.1 The type system at a glance
-- Listing 2 of 2 in this section, as printed in the book.

SELECT raw_price,
       TRY_CAST(raw_price AS DECIMAL(10, 2)) AS price
FROM staging_products
WHERE price IS NULL AND raw_price IS NOT NULL;
