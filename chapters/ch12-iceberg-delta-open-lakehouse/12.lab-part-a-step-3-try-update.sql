-- Mastering DuckDB and MotherDuck, Section 12 Hands-on lab
-- Listing 3 of 6 in this lab, as printed in the book.

UPDATE delta_daily_sales SET revenue = 0 WHERE seller_id = 1;
