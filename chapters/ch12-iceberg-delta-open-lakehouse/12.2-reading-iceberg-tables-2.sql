-- Mastering DuckDB and MotherDuck, Section 12.2 Reading Iceberg tables
-- Listing 2 of 2 in this section, as printed in the book.
-- Needs: cloud object storage and credentials; the iceberg extension.

FROM iceberg_scan('s3://partner-bucket/settlements',
                  allow_moved_paths = true,
                  snapshot_from_timestamp = TIMESTAMP '2026-12-01 00:00:00');
