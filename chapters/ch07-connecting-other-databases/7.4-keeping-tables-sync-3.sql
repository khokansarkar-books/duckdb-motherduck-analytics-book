-- Mastering DuckDB and MotherDuck, Section 7.4 Keeping tables in sync
-- Listing 3 of 3 in this section, as printed in the book.

INSERT INTO products_local
SELECT * FROM staging_products
ON CONFLICT (product_id) DO UPDATE SET
    price = excluded.price,
    updated_at = excluded.updated_at;
