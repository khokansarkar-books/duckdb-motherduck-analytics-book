-- Mastering DuckDB and MotherDuck, Section 11 Hands-on lab
-- Listing 1 of 9 in this lab, as printed in the book.
-- Needs: the ducklake extension.

ATTACH 'ducklake:marigold_lake.ducklake' AS lake (DATA_PATH 'lake_data/');

CREATE TABLE lake.orders AS FROM staging.orders;
SET VARIABLE load_snap = (SELECT max(snapshot_id) FROM lake.snapshots());

FROM lake.snapshots();
FROM ducklake_table_info('lake');
