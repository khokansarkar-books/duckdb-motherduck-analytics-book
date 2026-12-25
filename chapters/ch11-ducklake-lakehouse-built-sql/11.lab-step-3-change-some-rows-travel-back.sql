-- Mastering DuckDB and MotherDuck, Section 11 Hands-on lab
-- Listing 3 of 9 in this lab, as printed in the book.

UPDATE lake.orders SET total_amount = total_amount * 1.10
WHERE seller_id = 7 AND order_date >= DATE '2026-12-01';

DELETE FROM lake.orders WHERE order_id >= 90000000;
SET VARIABLE change_snap = (SELECT max(snapshot_id) FROM lake.snapshots());

SELECT sum(total_amount) FROM lake.orders WHERE seller_id = 7;
SELECT sum(total_amount) FROM lake.orders AT (VERSION => getvariable('load_snap')) WHERE seller_id = 7;
