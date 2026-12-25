-- Mastering DuckDB and MotherDuck, Section 3 Hands-on lab
-- Listing 6 of 8 in this lab, as printed in the book.

BEGIN TRANSACTION;
DELETE FROM orders_tbl WHERE seller_id = 1;
SELECT count(*) FROM orders_tbl;   -- 2,500 fewer rows
ROLLBACK;
SELECT count(*) FROM orders_tbl;   -- back to 1,000,000
