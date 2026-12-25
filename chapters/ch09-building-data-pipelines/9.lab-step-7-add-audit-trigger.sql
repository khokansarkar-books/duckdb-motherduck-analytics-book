-- Mastering DuckDB and MotherDuck, Section 9 Hands-on lab
-- Listing 8 of 8 in this lab, as printed in the book.

CREATE TABLE IF NOT EXISTS price_audit (
    product_id INTEGER, old_price DOUBLE, new_price DOUBLE, changed_at TIMESTAMP
);

DROP TRIGGER IF EXISTS audit_price_changes ON products_local;   -- in case you ran Section 9.3

CREATE TRIGGER audit_price_changes
AFTER UPDATE ON products_local
REFERENCING OLD TABLE AS old_rows NEW TABLE AS new_rows
FOR EACH STATEMENT
INSERT INTO price_audit
SELECT n.product_id, o.price, n.price, now()
FROM old_rows AS o JOIN new_rows AS n USING (product_id)
WHERE o.price IS DISTINCT FROM n.price;

UPDATE products_local SET price = price + 1 WHERE product_id <= 5;
FROM price_audit;
