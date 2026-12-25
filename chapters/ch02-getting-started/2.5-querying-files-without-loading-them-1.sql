-- Mastering DuckDB and MotherDuck, Section 2.5 Querying files without loading them
-- Listing 1 of 5 in this section, as printed in the book.

SELECT count(*) FROM 'orders.parquet';
SELECT * FROM 'sellers.csv' LIMIT 10;
FROM 'reviews.json';
