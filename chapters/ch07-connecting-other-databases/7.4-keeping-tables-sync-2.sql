-- Mastering DuckDB and MotherDuck, Section 7.4 Keeping tables in sync
-- Listing 2 of 3 in this section, as printed in the book.

UPDATE products_local AS t
SET price = s.price
FROM pg.public.price_changes AS s
WHERE t.product_id = s.product_id;
