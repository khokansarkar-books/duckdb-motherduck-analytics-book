-- Mastering DuckDB and MotherDuck, Section 5.2 Nested types
-- Listing 2 of 2 in this section, as printed in the book.

SELECT product_id, unnest(tags) AS tag
FROM products;                       -- one row per product and tag

SELECT product_id, size.*
FROM products;                       -- columns height and pot
