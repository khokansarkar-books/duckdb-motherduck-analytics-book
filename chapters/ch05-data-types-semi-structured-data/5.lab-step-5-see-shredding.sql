-- Mastering DuckDB and MotherDuck, Section 5 Hands-on lab
-- Listing 6 of 7 in this lab, as printed in the book.

CHECKPOINT;

SELECT DISTINCT column_path, segment_type
FROM pragma_storage_info('events')
WHERE column_name = 'data'
ORDER BY column_path;
