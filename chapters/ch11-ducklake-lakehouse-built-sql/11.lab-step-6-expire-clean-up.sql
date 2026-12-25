-- Mastering DuckDB and MotherDuck, Section 11 Hands-on lab
-- Listing 9 of 9 in this lab, as printed in the book.
-- Needs: the ducklake extension.

CALL ducklake_expire_snapshots('lake', older_than => now());
CALL ducklake_cleanup_old_files('lake', dry_run => true, cleanup_all => true);
CALL ducklake_cleanup_old_files('lake', cleanup_all => true);
