-- Mastering DuckDB and MotherDuck, Section 6.2 Parquet: reading metadata and writing well
-- Listing 1 of 2 in this section, as printed in the book.

SELECT row_group_id,
       any_value(row_group_num_rows) AS rows,
       sum(total_compressed_size) AS bytes,
       any_value(compression) AS compression
FROM parquet_metadata('orders.parquet')
GROUP BY ALL
ORDER BY row_group_id;
