-- Mastering DuckDB and MotherDuck, Section 11.5 Small files: data inlining and compaction
-- Listing 3 of 3 in this section, as printed in the book.
-- Needs: the ducklake extension.

CALL ducklake_expire_snapshots('lake', older_than => now() - INTERVAL 30 DAY);
CALL ducklake_cleanup_old_files('lake', older_than => now() - INTERVAL 30 DAY);
