-- Mastering DuckDB and MotherDuck, Section 3 Hands-on lab
-- Listing 5 of 8 in this lab, as printed in the book.

.timer on
SELECT count(*), sum(total_amount)
FROM orders_tbl
WHERE order_date = DATE '2026-11-15';

SELECT count(*), sum(total_amount)
FROM orders_shuffled
WHERE order_date = DATE '2026-11-15';
