-- Mastering DuckDB and MotherDuck, Section 11 Hands-on lab
-- Listing 6 of 9 in this lab, as printed in the book.

INSERT INTO lake.order_events
SELECT order_id, 'viewed', now() FROM staging.orders USING SAMPLE 1000 ROWS;
