-- Mastering DuckDB and MotherDuck, Section 11.5 Small files: data inlining and compaction
-- Listing 1 of 3 in this section, as printed in the book.
-- Needs: the ducklake extension.

-- For one session: an ATTACH option
ATTACH 'ducklake:marigold_lake.ducklake' AS lake (DATA_PATH 'lake_data/', DATA_INLINING_ROW_LIMIT 100);

-- Stored in the catalog for one table
CALL lake.set_option('data_inlining_row_limit', 50, table_name => 'orders');
