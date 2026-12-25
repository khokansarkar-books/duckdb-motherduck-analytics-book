-- Mastering DuckDB and MotherDuck, Section 11 Hands-on lab
-- Listing 2 of 9 in this lab, as printed in the book.
-- Needs: the ducklake extension.

INSERT INTO lake.orders
SELECT 90000000 + i, 42, DATE '2026-12-31', 25.00 FROM range(5) t(i);

FROM ducklake_table_info('lake');
