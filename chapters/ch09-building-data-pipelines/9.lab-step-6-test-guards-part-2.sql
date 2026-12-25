-- Mastering DuckDB and MotherDuck, Section 9 Hands-on lab
-- Listing 7 of 8 in this lab, as printed in the book.

INSERT INTO staging.orders (order_id, seller_id, order_date, total_amount) VALUES (99999998, 9999, DATE '2026-12-31', 10);

SELECT CASE WHEN count(*) > 0
            THEN error(count(*) || ' orders have an unknown seller') END
FROM staging.orders AS o
ANTI JOIN staging.sellers AS s USING (seller_id);
