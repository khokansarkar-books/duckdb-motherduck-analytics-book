-- Mastering DuckDB and MotherDuck, Section 3 Hands-on lab
-- Listing 7 of 8 in this lab, as printed in the book.

UPDATE orders_tbl SET total_amount = total_amount + 1 WHERE seller_id = 2;
