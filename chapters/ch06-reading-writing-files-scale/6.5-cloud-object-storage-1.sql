-- Mastering DuckDB and MotherDuck, Section 6.5 Cloud object storage
-- Listing 1 of 2 in this section, as printed in the book.
-- Needs: cloud object storage and credentials.

FROM 's3://marigold-exports/orders/2026/*.parquet';
FROM 'gs://marigold-partner/feeds/products.json';
FROM 'azure://marigold/clickstream/day=2026-12-01/*.parquet';
FROM 'r2://marigold-public/catalog.csv';
FROM 'https://example.com/data/sample.parquet';
