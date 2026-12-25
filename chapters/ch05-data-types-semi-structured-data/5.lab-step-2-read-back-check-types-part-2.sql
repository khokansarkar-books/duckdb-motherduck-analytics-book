-- Mastering DuckDB and MotherDuck, Section 5 Hands-on lab
-- Listing 3 of 7 in this lab, as printed in the book.

CREATE OR REPLACE TABLE products AS FROM read_json('products.json');
