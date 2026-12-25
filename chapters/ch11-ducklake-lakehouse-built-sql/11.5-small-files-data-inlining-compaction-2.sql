-- Mastering DuckDB and MotherDuck, Section 11.5 Small files: data inlining and compaction
-- Listing 2 of 3 in this section, as printed in the book.
-- Needs: the ducklake extension.

CALL ducklake_merge_adjacent_files('lake');
