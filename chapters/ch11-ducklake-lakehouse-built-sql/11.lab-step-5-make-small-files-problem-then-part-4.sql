-- Mastering DuckDB and MotherDuck, Section 11 Hands-on lab
-- Listing 8 of 9 in this lab, as printed in the book.
-- Needs: the ducklake extension.

CALL ducklake_flush_inlined_data('lake', table_name => 'order_events');
CALL ducklake_merge_adjacent_files('lake');
SELECT table_name, file_count FROM ducklake_table_info('lake') WHERE table_name = 'order_events';
