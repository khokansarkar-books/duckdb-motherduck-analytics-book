-- Mastering DuckDB and MotherDuck, Section 11 Hands-on lab
-- Listing 4 of 9 in this lab, as printed in the book.
-- Needs: the ducklake extension.

SELECT change_type, count(*)
FROM ducklake_table_changes('lake', 'main', 'orders',
                            getvariable('load_snap'), getvariable('change_snap'))
GROUP BY ALL;
