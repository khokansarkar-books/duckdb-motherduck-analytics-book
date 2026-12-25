-- Mastering DuckDB and MotherDuck, Section 11 Hands-on lab
-- Listing 7 of 9 in this lab, as printed in the book.
-- Needs: the ducklake extension.

CALL lake.set_option('data_inlining_row_limit', 10, table_name => 'order_events');
INSERT INTO lake.order_events SELECT order_id, 'shared', now() FROM staging.orders LIMIT 5;

SELECT table_name, file_count FROM ducklake_table_info('lake') WHERE table_name = 'order_events';
