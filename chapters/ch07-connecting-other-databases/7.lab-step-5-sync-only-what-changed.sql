-- Mastering DuckDB and MotherDuck, Section 7 Hands-on lab
-- Listing 5 of 5 in this lab, as printed in the book.

MERGE INTO products_local AS t
USING (
    FROM portal.products
    WHERE updated_at > (SELECT max(updated_at) FROM products_local)
) AS s
ON t.product_id = s.product_id
WHEN MATCHED AND s.discontinued = 1 THEN DELETE
WHEN MATCHED THEN UPDATE
WHEN NOT MATCHED THEN INSERT BY NAME;

SELECT count(*) FROM products_local;
