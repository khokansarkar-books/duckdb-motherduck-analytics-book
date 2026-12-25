-- Mastering DuckDB and MotherDuck, Section 7.4 Keeping tables in sync
-- Listing 1 of 3 in this section, as printed in the book.

MERGE INTO products_local AS t
USING pg.public.products AS s
ON t.product_id = s.product_id
WHEN MATCHED AND s.discontinued THEN DELETE
WHEN MATCHED THEN UPDATE SET name = s.name, price = s.price, updated_at = s.updated_at
WHEN NOT MATCHED THEN INSERT BY NAME
RETURNING product_id;
