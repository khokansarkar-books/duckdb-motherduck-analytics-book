-- Mastering DuckDB and MotherDuck, Section 3.6 Transactions, MVCC, the WAL and checkpoints
-- Listing 1 of 2 in this section, as printed in the book.

BEGIN TRANSACTION;
UPDATE orders_tbl SET total_amount = total_amount * 1.1 WHERE seller_id = 7;
DELETE FROM orders_tbl WHERE total_amount < 6;
COMMIT;   -- or ROLLBACK; to undo both
