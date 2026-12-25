-- Mastering DuckDB and MotherDuck, Section 12.2 Reading Iceberg tables
-- Listing 1 of 2 in this section, as printed in the book.
-- Needs: cloud object storage and credentials; the iceberg extension.

SELECT count(*)
FROM iceberg_scan('s3://partner-bucket/settlements/metadata/v12.metadata.json');
