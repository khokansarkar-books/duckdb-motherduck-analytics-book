-- Mastering DuckDB and MotherDuck, Section 9.3 Data quality: constraints, triggers and checks
-- Listing 2 of 3 in this section, as printed in the book.

CREATE TABLE price_audit (
    product_id INTEGER, old_price DOUBLE, new_price DOUBLE, changed_at TIMESTAMP
);

CREATE TRIGGER audit_price_changes
AFTER UPDATE ON products_local
REFERENCING OLD TABLE AS old_rows NEW TABLE AS new_rows
FOR EACH STATEMENT
INSERT INTO price_audit
SELECT n.product_id, o.price, n.price, now()
FROM old_rows AS o
JOIN new_rows AS n USING (product_id)
WHERE o.price IS DISTINCT FROM n.price;
