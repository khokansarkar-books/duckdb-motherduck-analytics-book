-- Mastering DuckDB and MotherDuck, Section 11 Hands-on lab
-- Listing 5 of 9 in this lab, as printed in the book.

CREATE TABLE lake.order_events (order_id BIGINT, event VARCHAR, event_at TIMESTAMP);
CALL lake.set_option('data_inlining_row_limit', 0, table_name => 'order_events');
