# Listings by chapter

Every code listing in *Mastering DuckDB and MotherDuck* (January 2027 edition), exactly as printed, one file per listing. Files are named by section number; `N.lab-step-…` files are the hands-on lab at the end of chapter N.

Each file starts with a short comment that names its section and says whether it is a fragment and what it needs beyond a local DuckDB. Corrections are listed in [`../ERRATA.md`](../ERRATA.md); the files here stay as printed.

**Legend:** *fragment* = part of a longer listing or a pattern; *MotherDuck*, *Quack*, *PostgreSQL* and so on = what the listing needs to run.


## Chapter 1: Why DuckDB and MotherDuck

| File | Section | Notes |
| --- | --- | --- |
| [`1.3-what-makes-duckdb-fast.sql`](ch01-why-duckdb-motherduck/1.3-what-makes-duckdb-fast.sql) | 1.3 What makes DuckDB fast |  |
| [`1.lab-step-1-install-duckdb-cli.sh`](ch01-why-duckdb-motherduck/1.lab-step-1-install-duckdb-cli.sh) | Hands-on lab | shell |
| [`1.lab-step-2-start-duckdb-check-version.sh`](ch01-why-duckdb-motherduck/1.lab-step-2-start-duckdb-check-version.sh) | Hands-on lab | shell |
| [`1.lab-step-2-start-duckdb-check-version-part-2.sql`](ch01-why-duckdb-motherduck/1.lab-step-2-start-duckdb-check-version-part-2.sql) | Hands-on lab |  |
| [`1.lab-step-3-create-sample-order-file.sql`](ch01-why-duckdb-motherduck/1.lab-step-3-create-sample-order-file.sql) | Hands-on lab |  |
| [`1.lab-step-4-query-file-place.sql`](ch01-why-duckdb-motherduck/1.lab-step-4-query-file-place.sql) | Hands-on lab |  |

## Chapter 2: Getting Started

| File | Section | Notes |
| --- | --- | --- |
| [`2.2-duckdb-cli-1.sh`](ch02-getting-started/2.2-duckdb-cli-1.sh) | 2.2 The DuckDB CLI | shell |
| [`2.2-duckdb-cli-2.txt`](ch02-getting-started/2.2-duckdb-cli-2.txt) | 2.2 The DuckDB CLI | as printed, not runnable |
| [`2.2-duckdb-cli-3.sh`](ch02-getting-started/2.2-duckdb-cli-3.sh) | 2.2 The DuckDB CLI | shell |
| [`2.2-duckdb-cli-4.sql`](ch02-getting-started/2.2-duckdb-cli-4.sql) | 2.2 The DuckDB CLI |  |
| [`2.2-duckdb-cli-5.sh`](ch02-getting-started/2.2-duckdb-cli-5.sh) | 2.2 The DuckDB CLI | shell |
| [`2.2-duckdb-cli-6.sh`](ch02-getting-started/2.2-duckdb-cli-6.sh) | 2.2 The DuckDB CLI | shell |
| [`2.3-duckdb-ui-1.sh`](ch02-getting-started/2.3-duckdb-ui-1.sh) | 2.3 The DuckDB UI | shell |
| [`2.3-duckdb-ui-2.sql`](ch02-getting-started/2.3-duckdb-ui-2.sql) | 2.3 The DuckDB UI |  |
| [`2.4-duckdb-python-node-js-1.py`](ch02-getting-started/2.4-duckdb-python-node-js-1.py) | 2.4 DuckDB from Python and Node.js |  |
| [`2.4-duckdb-python-node-js-2.py`](ch02-getting-started/2.4-duckdb-python-node-js-2.py) | 2.4 DuckDB from Python and Node.js |  |
| [`2.4-duckdb-python-node-js-3.py`](ch02-getting-started/2.4-duckdb-python-node-js-3.py) | 2.4 DuckDB from Python and Node.js |  |
| [`2.4-duckdb-python-node-js-4.mjs`](ch02-getting-started/2.4-duckdb-python-node-js-4.mjs) | 2.4 DuckDB from Python and Node.js |  |
| [`2.5-querying-files-without-loading-them-1.sql`](ch02-getting-started/2.5-querying-files-without-loading-them-1.sql) | 2.5 Querying files without loading them |  |
| [`2.5-querying-files-without-loading-them-2.sql`](ch02-getting-started/2.5-querying-files-without-loading-them-2.sql) | 2.5 Querying files without loading them |  |
| [`2.5-querying-files-without-loading-them-3.sql`](ch02-getting-started/2.5-querying-files-without-loading-them-3.sql) | 2.5 Querying files without loading them |  |
| [`2.5-querying-files-without-loading-them-4.sql`](ch02-getting-started/2.5-querying-files-without-loading-them-4.sql) | 2.5 Querying files without loading them |  |
| [`2.5-querying-files-without-loading-them-5.sql`](ch02-getting-started/2.5-querying-files-without-loading-them-5.sql) | 2.5 Querying files without loading them |  |
| [`2.6-agent-mode-ai-coding-assistants.sh`](ch02-getting-started/2.6-agent-mode-ai-coding-assistants.sh) | 2.6 Agent mode for AI coding assistants | shell |
| [`2.7-duckdb-wasm-browser.sh`](ch02-getting-started/2.7-duckdb-wasm-browser.sh) | 2.7 DuckDB-Wasm in the browser | shell |
| [`2.lab-step-1-create-sellers-file.sql`](ch02-getting-started/2.lab-step-1-create-sellers-file.sql) | Hands-on lab |  |
| [`2.lab-step-2-create-database.sh`](ch02-getting-started/2.lab-step-2-create-database.sh) | Hands-on lab | shell |
| [`2.lab-step-2-create-database-part-2.sql`](ch02-getting-started/2.lab-step-2-create-database-part-2.sql) | Hands-on lab |  |
| [`2.lab-step-3-inspect-data.sql`](ch02-getting-started/2.lab-step-3-inspect-data.sql) | Hands-on lab |  |
| [`2.lab-step-4-join-table-file.sql`](ch02-getting-started/2.lab-step-4-join-table-file.sql) | Hands-on lab |  |
| [`2.lab-step-5-open-same-database-ui-python.sh`](ch02-getting-started/2.lab-step-5-open-same-database-ui-python.sh) | Hands-on lab | shell |
| [`2.lab-step-5-open-same-database-ui-python-part-2.py`](ch02-getting-started/2.lab-step-5-open-same-database-ui-python-part-2.py) | Hands-on lab |  |

## Chapter 3: How DuckDB Works Inside

| File | Section | Notes |
| --- | --- | --- |
| [`3.2-reading-query-plans-1.sql`](ch03-how-duckdb-works-inside/3.2-reading-query-plans-1.sql) | 3.2 Reading query plans |  |
| [`3.2-reading-query-plans-2.sql`](ch03-how-duckdb-works-inside/3.2-reading-query-plans-2.sql) | 3.2 Reading query plans |  |
| [`3.4-duckdb-2-0-storage-format-1.sql`](ch03-how-duckdb-works-inside/3.4-duckdb-2-0-storage-format-1.sql) | 3.4 The DuckDB 2.0 storage format |  |
| [`3.4-duckdb-2-0-storage-format-2.sh`](ch03-how-duckdb-works-inside/3.4-duckdb-2-0-storage-format-2.sh) | 3.4 The DuckDB 2.0 storage format | shell |
| [`3.4-duckdb-2-0-storage-format-3.sql`](ch03-how-duckdb-works-inside/3.4-duckdb-2-0-storage-format-3.sql) | 3.4 The DuckDB 2.0 storage format |  |
| [`3.4-duckdb-2-0-storage-format-4.sh`](ch03-how-duckdb-works-inside/3.4-duckdb-2-0-storage-format-4.sh) | 3.4 The DuckDB 2.0 storage format | shell |
| [`3.5-memory-buffer-manager.sql`](ch03-how-duckdb-works-inside/3.5-memory-buffer-manager.sql) | 3.5 Memory and the buffer manager |  |
| [`3.6-transactions-mvcc-wal-checkpoints-1.sql`](ch03-how-duckdb-works-inside/3.6-transactions-mvcc-wal-checkpoints-1.sql) | 3.6 Transactions, MVCC, the WAL and checkpoints |  |
| [`3.6-transactions-mvcc-wal-checkpoints-2.sql`](ch03-how-duckdb-works-inside/3.6-transactions-mvcc-wal-checkpoints-2.sql) | 3.6 Transactions, MVCC, the WAL and checkpoints |  |
| [`3.lab-step-1-open-database-check-storage-version.sh`](ch03-how-duckdb-works-inside/3.lab-step-1-open-database-check-storage-version.sh) | Hands-on lab | shell |
| [`3.lab-step-1-open-database-check-storage-version-part-2.sql`](ch03-how-duckdb-works-inside/3.lab-step-1-open-database-check-storage-version-part-2.sql) | Hands-on lab |  |
| [`3.lab-step-2-load-orders-twice-once-sorted.sql`](ch03-how-duckdb-works-inside/3.lab-step-2-load-orders-twice-once-sorted.sql) | Hands-on lab |  |
| [`3.lab-step-3-see-how-duckdb-stored-compressed.sql`](ch03-how-duckdb-works-inside/3.lab-step-3-see-how-duckdb-stored-compressed.sql) | Hands-on lab |  |
| [`3.lab-step-4-watch-zone-maps-skip-data.sql`](ch03-how-duckdb-works-inside/3.lab-step-4-watch-zone-maps-skip-data.sql) | Hands-on lab |  |
| [`3.lab-step-5-use-transaction.sql`](ch03-how-duckdb-works-inside/3.lab-step-5-use-transaction.sql) | Hands-on lab |  |
| [`3.lab-step-6-see-wal-checkpoint.sql`](ch03-how-duckdb-works-inside/3.lab-step-6-see-wal-checkpoint.sql) | Hands-on lab |  |
| [`3.lab-step-6-see-wal-checkpoint-part-2.sh`](ch03-how-duckdb-works-inside/3.lab-step-6-see-wal-checkpoint-part-2.sh) | Hands-on lab | shell |

## Chapter 4: Friendly SQL

| File | Section | Notes |
| --- | --- | --- |
| [`4.1-shorter-everyday-queries-1.sql`](ch04-friendly-sql/4.1-shorter-everyday-queries-1.sql) | 4.1 Shorter everyday queries |  |
| [`4.1-shorter-everyday-queries-2.sql`](ch04-friendly-sql/4.1-shorter-everyday-queries-2.sql) | 4.1 Shorter everyday queries |  |
| [`4.1-shorter-everyday-queries-3.sql`](ch04-friendly-sql/4.1-shorter-everyday-queries-3.sql) | 4.1 Shorter everyday queries |  |
| [`4.2-working-many-columns-1.sql`](ch04-friendly-sql/4.2-working-many-columns-1.sql) | 4.2 Working with many columns |  |
| [`4.2-working-many-columns-2.sql`](ch04-friendly-sql/4.2-working-many-columns-2.sql) | 4.2 Working with many columns |  |
| [`4.2-working-many-columns-3.sql`](ch04-friendly-sql/4.2-working-many-columns-3.sql) | 4.2 Working with many columns |  |
| [`4.3-reshaping-pivot-unpivot-1.sql`](ch04-friendly-sql/4.3-reshaping-pivot-unpivot-1.sql) | 4.3 Reshaping with PIVOT and UNPIVOT |  |
| [`4.3-reshaping-pivot-unpivot-2.sql`](ch04-friendly-sql/4.3-reshaping-pivot-unpivot-2.sql) | 4.3 Reshaping with PIVOT and UNPIVOT |  |
| [`4.4-picking-rows-qualify-arg-max-1.sql`](ch04-friendly-sql/4.4-picking-rows-qualify-arg-max-1.sql) | 4.4 Picking rows: QUALIFY, arg_max and FILTER |  |
| [`4.4-picking-rows-qualify-arg-max-2.sql`](ch04-friendly-sql/4.4-picking-rows-qualify-arg-max-2.sql) | 4.4 Picking rows: QUALIFY, arg_max and FILTER |  |
| [`4.4-picking-rows-qualify-arg-max-3.sql`](ch04-friendly-sql/4.4-picking-rows-qualify-arg-max-3.sql) | 4.4 Picking rows: QUALIFY, arg_max and FILTER |  |
| [`4.5-joins-closest-match-asof-nearest-1.sql`](ch04-friendly-sql/4.5-joins-closest-match-asof-nearest-1.sql) | 4.5 Joins on the closest match: ASOF and NEAREST |  |
| [`4.5-joins-closest-match-asof-nearest-2.sql`](ch04-friendly-sql/4.5-joins-closest-match-asof-nearest-2.sql) | 4.5 Joins on the closest match: ASOF and NEAREST |  |
| [`4.5-joins-closest-match-asof-nearest-3.sql`](ch04-friendly-sql/4.5-joins-closest-match-asof-nearest-3.sql) | 4.5 Joins on the closest match: ASOF and NEAREST |  |
| [`4.6-lists-lambdas-function-chaining-1.sql`](ch04-friendly-sql/4.6-lists-lambdas-function-chaining-1.sql) | 4.6 Lists, lambdas and function chaining |  |
| [`4.6-lists-lambdas-function-chaining-2.sql`](ch04-friendly-sql/4.6-lists-lambdas-function-chaining-2.sql) | 4.6 Lists, lambdas and function chaining | spatial |
| [`4.6-lists-lambdas-function-chaining-3.sql`](ch04-friendly-sql/4.6-lists-lambdas-function-chaining-3.sql) | 4.6 Lists, lambdas and function chaining |  |
| [`4.6-lists-lambdas-function-chaining-4.sql`](ch04-friendly-sql/4.6-lists-lambdas-function-chaining-4.sql) | 4.6 Lists, lambdas and function chaining |  |
| [`4.7-reusable-logic-macros-variables-data-1.sql`](ch04-friendly-sql/4.7-reusable-logic-macros-variables-data-1.sql) | 4.7 Reusable logic: macros, variables and data-modifying CTEs |  |
| [`4.7-reusable-logic-macros-variables-data-2.sql`](ch04-friendly-sql/4.7-reusable-logic-macros-variables-data-2.sql) | 4.7 Reusable logic: macros, variables and data-modifying CTEs |  |
| [`4.7-reusable-logic-macros-variables-data-3.sql`](ch04-friendly-sql/4.7-reusable-logic-macros-variables-data-3.sql) | 4.7 Reusable logic: macros, variables and data-modifying CTEs |  |
| [`4.7-reusable-logic-macros-variables-data-4.sql`](ch04-friendly-sql/4.7-reusable-logic-macros-variables-data-4.sql) | 4.7 Reusable logic: macros, variables and data-modifying CTEs |  |
| [`4.lab-step-1-create-order-lines-table.sql`](ch04-friendly-sql/4.lab-step-1-create-order-lines-table.sql) | Hands-on lab |  |
| [`4.lab-step-2-totals-every-amount-column-status.sql`](ch04-friendly-sql/4.lab-step-2-totals-every-amount-column-status.sql) | Hands-on lab |  |
| [`4.lab-step-3-top-two-sellers-each-country.sql`](ch04-friendly-sql/4.lab-step-3-top-two-sellers-each-country.sql) | Hands-on lab |  |
| [`4.lab-step-4-monthly-revenue-country-last-quarter.sql`](ch04-friendly-sql/4.lab-step-4-monthly-revenue-country-last-quarter.sql) | Hands-on lab |  |
| [`4.lab-step-5-price-each-order.sql`](ch04-friendly-sql/4.lab-step-5-price-each-order.sql) | Hands-on lab |  |
| [`4.lab-step-6-archive-cancelled-lines-one-statement.sql`](ch04-friendly-sql/4.lab-step-6-archive-cancelled-lines-one-statement.sql) | Hands-on lab |  |

## Chapter 5: Data Types and Semi-Structured Data

| File | Section | Notes |
| --- | --- | --- |
| [`5.1-type-system-glance-1.sql`](ch05-data-types-semi-structured-data/5.1-type-system-glance-1.sql) | 5.1 The type system at a glance |  |
| [`5.1-type-system-glance-2.sql`](ch05-data-types-semi-structured-data/5.1-type-system-glance-2.sql) | 5.1 The type system at a glance |  |
| [`5.2-nested-types-1.sql`](ch05-data-types-semi-structured-data/5.2-nested-types-1.sql) | 5.2 Nested types | spatial |
| [`5.2-nested-types-2.sql`](ch05-data-types-semi-structured-data/5.2-nested-types-2.sql) | 5.2 Nested types |  |
| [`5.3-json.sql`](ch05-data-types-semi-structured-data/5.3-json.sql) | 5.3 JSON |  |
| [`5.4-variant-shredded-storage-1.sql`](ch05-data-types-semi-structured-data/5.4-variant-shredded-storage-1.sql) | 5.4 VARIANT and shredded storage |  |
| [`5.4-variant-shredded-storage-2.sql`](ch05-data-types-semi-structured-data/5.4-variant-shredded-storage-2.sql) | 5.4 VARIANT and shredded storage |  |
| [`5.5-geometry-spatial-extension-1.sql`](ch05-data-types-semi-structured-data/5.5-geometry-spatial-extension-1.sql) | 5.5 GEOMETRY and the spatial extension | spatial |
| [`5.5-geometry-spatial-extension-2.sql`](ch05-data-types-semi-structured-data/5.5-geometry-spatial-extension-2.sql) | 5.5 GEOMETRY and the spatial extension | spatial |
| [`5.lab-step-1-create-json-product-feed.sql`](ch05-data-types-semi-structured-data/5.lab-step-1-create-json-product-feed.sql) | Hands-on lab |  |
| [`5.lab-step-2-read-back-check-types.sql`](ch05-data-types-semi-structured-data/5.lab-step-2-read-back-check-types.sql) | Hands-on lab |  |
| [`5.lab-step-2-read-back-check-types-part-2.sql`](ch05-data-types-semi-structured-data/5.lab-step-2-read-back-check-types-part-2.sql) | Hands-on lab |  |
| [`5.lab-step-3-query-nested-fields.sql`](ch05-data-types-semi-structured-data/5.lab-step-3-query-nested-fields.sql) | Hands-on lab |  |
| [`5.lab-step-4-store-events-as-variant.sql`](ch05-data-types-semi-structured-data/5.lab-step-4-store-events-as-variant.sql) | Hands-on lab |  |
| [`5.lab-step-5-see-shredding.sql`](ch05-data-types-semi-structured-data/5.lab-step-5-see-shredding.sql) | Hands-on lab |  |
| [`5.lab-step-6-place-sellers-delivery-zones.sql`](ch05-data-types-semi-structured-data/5.lab-step-6-place-sellers-delivery-zones.sql) | Hands-on lab | spatial |

## Chapter 6: Reading and Writing Files at Scale

| File | Section | Notes |
| --- | --- | --- |
| [`6.1-csv-files-sniffer-1.sql`](ch06-reading-writing-files-scale/6.1-csv-files-sniffer-1.sql) | 6.1 CSV files and the sniffer |  |
| [`6.1-csv-files-sniffer-2.sql`](ch06-reading-writing-files-scale/6.1-csv-files-sniffer-2.sql) | 6.1 CSV files and the sniffer |  |
| [`6.1-csv-files-sniffer-3.sql`](ch06-reading-writing-files-scale/6.1-csv-files-sniffer-3.sql) | 6.1 CSV files and the sniffer |  |
| [`6.2-parquet-reading-metadata-writing-well-1.sql`](ch06-reading-writing-files-scale/6.2-parquet-reading-metadata-writing-well-1.sql) | 6.2 Parquet: reading metadata and writing well |  |
| [`6.2-parquet-reading-metadata-writing-well-2.sql`](ch06-reading-writing-files-scale/6.2-parquet-reading-metadata-writing-well-2.sql) | 6.2 Parquet: reading metadata and writing well |  |
| [`6.3-json-excel-avro-other-formats-1.sql`](ch06-reading-writing-files-scale/6.3-json-excel-avro-other-formats-1.sql) | 6.3 JSON, Excel, Avro and other formats |  |
| [`6.3-json-excel-avro-other-formats-2.sql`](ch06-reading-writing-files-scale/6.3-json-excel-avro-other-formats-2.sql) | 6.3 JSON, Excel, Avro and other formats |  |
| [`6.4-many-files-globs-hive-partitioning-1.sql`](ch06-reading-writing-files-scale/6.4-many-files-globs-hive-partitioning-1.sql) | 6.4 Many files: globs, hive partitioning and partitioned writes |  |
| [`6.4-many-files-globs-hive-partitioning-2.sql`](ch06-reading-writing-files-scale/6.4-many-files-globs-hive-partitioning-2.sql) | 6.4 Many files: globs, hive partitioning and partitioned writes |  |
| [`6.4-many-files-globs-hive-partitioning-3.sql`](ch06-reading-writing-files-scale/6.4-many-files-globs-hive-partitioning-3.sql) | 6.4 Many files: globs, hive partitioning and partitioned writes |  |
| [`6.4-many-files-globs-hive-partitioning-4.sql`](ch06-reading-writing-files-scale/6.4-many-files-globs-hive-partitioning-4.sql) | 6.4 Many files: globs, hive partitioning and partitioned writes |  |
| [`6.5-cloud-object-storage-1.sql`](ch06-reading-writing-files-scale/6.5-cloud-object-storage-1.sql) | 6.5 Cloud object storage | cloud storage |
| [`6.5-cloud-object-storage-2.sql`](ch06-reading-writing-files-scale/6.5-cloud-object-storage-2.sql) | 6.5 Cloud object storage |  |
| [`6.lab-step-1-write-partitioned-dataset.sql`](ch06-reading-writing-files-scale/6.lab-step-1-write-partitioned-dataset.sql) | Hands-on lab |  |
| [`6.lab-step-2-look-what-was-written.sql`](ch06-reading-writing-files-scale/6.lab-step-2-look-what-was-written.sql) | Hands-on lab |  |
| [`6.lab-step-3-prove-that-pruning-works.sql`](ch06-reading-writing-files-scale/6.lab-step-3-prove-that-pruning-works.sql) | Hands-on lab |  |
| [`6.lab-step-4-create-messy-csv.sql`](ch06-reading-writing-files-scale/6.lab-step-4-create-messy-csv.sql) | Hands-on lab |  |
| [`6.lab-step-5-see-what-sniffer-makes.sql`](ch06-reading-writing-files-scale/6.lab-step-5-see-what-sniffer-makes.sql) | Hands-on lab |  |
| [`6.lab-step-6-load-good-rows-keep-bad.sql`](ch06-reading-writing-files-scale/6.lab-step-6-load-good-rows-keep-bad.sql) | Hands-on lab |  |

## Chapter 7: Connecting to Other Databases

| File | Section | Notes |
| --- | --- | --- |
| [`7.1-attaching-postgresql-mysql-sqlite-1.sql`](ch07-connecting-other-databases/7.1-attaching-postgresql-mysql-sqlite-1.sql) | 7.1 Attaching PostgreSQL, MySQL and SQLite | PostgreSQL, MySQL |
| [`7.1-attaching-postgresql-mysql-sqlite-2.sql`](ch07-connecting-other-databases/7.1-attaching-postgresql-mysql-sqlite-2.sql) | 7.1 Attaching PostgreSQL, MySQL and SQLite |  |
| [`7.1-attaching-postgresql-mysql-sqlite-3.sql`](ch07-connecting-other-databases/7.1-attaching-postgresql-mysql-sqlite-3.sql) | 7.1 Attaching PostgreSQL, MySQL and SQLite | PostgreSQL |
| [`7.2-querying-across-databases-1.sql`](ch07-connecting-other-databases/7.2-querying-across-databases-1.sql) | 7.2 Querying across databases |  |
| [`7.2-querying-across-databases-2.sql`](ch07-connecting-other-databases/7.2-querying-across-databases-2.sql) | 7.2 Querying across databases | PostgreSQL |
| [`7.2-querying-across-databases-3.sql`](ch07-connecting-other-databases/7.2-querying-across-databases-3.sql) | 7.2 Querying across databases | PostgreSQL |
| [`7.2-querying-across-databases-4.sql`](ch07-connecting-other-databases/7.2-querying-across-databases-4.sql) | 7.2 Querying across databases |  |
| [`7.3-everything-else-through-odbc.sql`](ch07-connecting-other-databases/7.3-everything-else-through-odbc.sql) | 7.3 Everything else through ODBC | ODBC |
| [`7.4-keeping-tables-sync-1.sql`](ch07-connecting-other-databases/7.4-keeping-tables-sync-1.sql) | 7.4 Keeping tables in sync |  |
| [`7.4-keeping-tables-sync-2.sql`](ch07-connecting-other-databases/7.4-keeping-tables-sync-2.sql) | 7.4 Keeping tables in sync |  |
| [`7.4-keeping-tables-sync-3.sql`](ch07-connecting-other-databases/7.4-keeping-tables-sync-3.sql) | 7.4 Keeping tables in sync |  |
| [`7.lab-step-1-create-seller-portal-sqlite.sql`](ch07-connecting-other-databases/7.lab-step-1-create-seller-portal-sqlite.sql) | Hands-on lab |  |
| [`7.lab-step-2-query-across-sqlite-parquet-duckdb.sql`](ch07-connecting-other-databases/7.lab-step-2-query-across-sqlite-parquet-duckdb.sql) | Hands-on lab |  |
| [`7.lab-step-3-make-local-copy-primary-key.sql`](ch07-connecting-other-databases/7.lab-step-3-make-local-copy-primary-key.sql) | Hands-on lab |  |
| [`7.lab-step-4-change-source.sql`](ch07-connecting-other-databases/7.lab-step-4-change-source.sql) | Hands-on lab |  |
| [`7.lab-step-5-sync-only-what-changed.sql`](ch07-connecting-other-databases/7.lab-step-5-sync-only-what-changed.sql) | Hands-on lab |  |

## Chapter 8: DuckDB with Python and Dataframes

| File | Section | Notes |
| --- | --- | --- |
| [`8.1-python-api-duckdb-2-0-1.py`](ch08-duckdb-python-dataframes/8.1-python-api-duckdb-2-0-1.py) | 8.1 The Python API in DuckDB 2.0 |  |
| [`8.1-python-api-duckdb-2-0-2.py`](ch08-duckdb-python-dataframes/8.1-python-api-duckdb-2-0-2.py) | 8.1 The Python API in DuckDB 2.0 |  |
| [`8.2-relational-api-1.py`](ch08-duckdb-python-dataframes/8.2-relational-api-1.py) | 8.2 The relational API |  |
| [`8.2-relational-api-2.py`](ch08-duckdb-python-dataframes/8.2-relational-api-2.py) | 8.2 The relational API |  |
| [`8.3-zero-copy-exchange-pandas-polars.py`](ch08-duckdb-python-dataframes/8.3-zero-copy-exchange-pandas-polars.py) | 8.3 Zero-copy exchange with pandas, Polars and Arrow |  |
| [`8.4-getting-python-data-1.py`](ch08-duckdb-python-dataframes/8.4-getting-python-data-1.py) | 8.4 Getting Python data in |  |
| [`8.4-getting-python-data-2.py`](ch08-duckdb-python-dataframes/8.4-getting-python-data-2.py) | 8.4 Getting Python data in |  |
| [`8.4-getting-python-data-3.py`](ch08-duckdb-python-dataframes/8.4-getting-python-data-3.py) | 8.4 Getting Python data in |  |
| [`8.5-duckdb-notebooks-data-science.py`](ch08-duckdb-python-dataframes/8.5-duckdb-notebooks-data-science.py) | 8.5 DuckDB in notebooks and data science |  |
| [`8.lab-step-1-install-packages.sh`](ch08-duckdb-python-dataframes/8.lab-step-1-install-packages.sh) | Hands-on lab | shell |
| [`8.lab-step-2-aggregate-duckdb-relational-api.py`](ch08-duckdb-python-dataframes/8.lab-step-2-aggregate-duckdb-relational-api.py) | Hands-on lab |  |
| [`8.lab-step-3-add-rolling-feature-polars.py`](ch08-duckdb-python-dataframes/8.lab-step-3-add-rolling-feature-polars.py) | Hands-on lab |  |
| [`8.lab-step-4-store-features-duckdb.py`](ch08-duckdb-python-dataframes/8.lab-step-4-store-features-duckdb.py) | Hands-on lab |  |
| [`8.lab-step-5-log-run-appender.py`](ch08-duckdb-python-dataframes/8.lab-step-5-log-run-appender.py) | Hands-on lab |  |

## Chapter 9: Building Data Pipelines

| File | Section | Notes |
| --- | --- | --- |
| [`9.1-pipeline-layers-raw-staging-marts.sql`](ch09-building-data-pipelines/9.1-pipeline-layers-raw-staging-marts.sql) | 9.1 Pipeline layers: raw, staging and marts |  |
| [`9.2-incremental-loads-slowly-changing-dimensions-1.sql`](ch09-building-data-pipelines/9.2-incremental-loads-slowly-changing-dimensions-1.sql) | 9.2 Incremental loads and slowly changing dimensions |  |
| [`9.2-incremental-loads-slowly-changing-dimensions-2.sql`](ch09-building-data-pipelines/9.2-incremental-loads-slowly-changing-dimensions-2.sql) | 9.2 Incremental loads and slowly changing dimensions |  |
| [`9.2-incremental-loads-slowly-changing-dimensions-3.sql`](ch09-building-data-pipelines/9.2-incremental-loads-slowly-changing-dimensions-3.sql) | 9.2 Incremental loads and slowly changing dimensions |  |
| [`9.2-incremental-loads-slowly-changing-dimensions-4.sql`](ch09-building-data-pipelines/9.2-incremental-loads-slowly-changing-dimensions-4.sql) | 9.2 Incremental loads and slowly changing dimensions |  |
| [`9.2-incremental-loads-slowly-changing-dimensions-5.sql`](ch09-building-data-pipelines/9.2-incremental-loads-slowly-changing-dimensions-5.sql) | 9.2 Incremental loads and slowly changing dimensions |  |
| [`9.3-data-quality-constraints-triggers-checks-1.sql`](ch09-building-data-pipelines/9.3-data-quality-constraints-triggers-checks-1.sql) | 9.3 Data quality: constraints, triggers and checks |  |
| [`9.3-data-quality-constraints-triggers-checks-2.sql`](ch09-building-data-pipelines/9.3-data-quality-constraints-triggers-checks-2.sql) | 9.3 Data quality: constraints, triggers and checks |  |
| [`9.3-data-quality-constraints-triggers-checks-3.sql`](ch09-building-data-pipelines/9.3-data-quality-constraints-triggers-checks-3.sql) | 9.3 Data quality: constraints, triggers and checks |  |
| [`9.4-dbt-duckdb-1.yml`](ch09-building-data-pipelines/9.4-dbt-duckdb-1.yml) | 9.4 dbt with DuckDB |  |
| [`9.4-dbt-duckdb-2.txt`](ch09-building-data-pipelines/9.4-dbt-duckdb-2.txt) | 9.4 dbt with DuckDB | as printed, not runnable |
| [`9.4-dbt-duckdb-3.sql`](ch09-building-data-pipelines/9.4-dbt-duckdb-3.sql) | 9.4 dbt with DuckDB | dbt model |
| [`9.4-dbt-duckdb-4.yml`](ch09-building-data-pipelines/9.4-dbt-duckdb-4.yml) | 9.4 dbt with DuckDB |  |
| [`9.lab-step-1-create-layers-raw-views.sql`](ch09-building-data-pipelines/9.lab-step-1-create-layers-raw-views.sql) | Hands-on lab |  |
| [`9.lab-step-2-create-staging-tables-constraints-load.sql`](ch09-building-data-pipelines/9.lab-step-2-create-staging-tables-constraints-load.sql) | Hands-on lab |  |
| [`9.lab-step-3-build-type-2-seller-dimension.sql`](ch09-building-data-pipelines/9.lab-step-3-build-type-2-seller-dimension.sql) | Hands-on lab |  |
| [`9.lab-step-4-seller-moves-country.sql`](ch09-building-data-pipelines/9.lab-step-4-seller-moves-country.sql) | Hands-on lab |  |
| [`9.lab-step-5-build-fact-table-right-country.sql`](ch09-building-data-pipelines/9.lab-step-5-build-fact-table-right-country.sql) | Hands-on lab |  |
| [`9.lab-step-6-test-guards.sql`](ch09-building-data-pipelines/9.lab-step-6-test-guards.sql) | Hands-on lab |  |
| [`9.lab-step-6-test-guards-part-2.sql`](ch09-building-data-pipelines/9.lab-step-6-test-guards-part-2.sql) | Hands-on lab |  |
| [`9.lab-step-7-add-audit-trigger.sql`](ch09-building-data-pipelines/9.lab-step-7-add-audit-trigger.sql) | Hands-on lab |  |

## Chapter 10: DuckDB as a Server: Quack and CONNECT

| File | Section | Notes |
| --- | --- | --- |
| [`10.2-starting-quack-server-1.sql`](ch10-duckdb-as-server-quack-connect/10.2-starting-quack-server-1.sql) | 10.2 Starting a Quack server | Quack |
| [`10.2-starting-quack-server-2.sql`](ch10-duckdb-as-server-quack-connect/10.2-starting-quack-server-2.sql) | 10.2 Starting a Quack server | Quack |
| [`10.3-talking-server-attach-connect-quack-1.sql`](ch10-duckdb-as-server-quack-connect/10.3-talking-server-attach-connect-quack-1.sql) | 10.3 Talking to a server: ATTACH, CONNECT and quack_query | Quack |
| [`10.3-talking-server-attach-connect-quack-2.sql`](ch10-duckdb-as-server-quack-connect/10.3-talking-server-attach-connect-quack-2.sql) | 10.3 Talking to a server: ATTACH, CONNECT and quack_query |  |
| [`10.3-talking-server-attach-connect-quack-3.sql`](ch10-duckdb-as-server-quack-connect/10.3-talking-server-attach-connect-quack-3.sql) | 10.3 Talking to a server: ATTACH, CONNECT and quack_query | Quack |
| [`10.3-talking-server-attach-connect-quack-4.sql`](ch10-duckdb-as-server-quack-connect/10.3-talking-server-attach-connect-quack-4.sql) | 10.3 Talking to a server: ATTACH, CONNECT and quack_query | Quack |
| [`10.3-talking-server-attach-connect-quack-5.py`](ch10-duckdb-as-server-quack-connect/10.3-talking-server-attach-connect-quack-5.py) | 10.3 Talking to a server: ATTACH, CONNECT and quack_query | Quack |
| [`10.4-connect-beyond-duckdb-postgresql-mysql-1.sql`](ch10-duckdb-as-server-quack-connect/10.4-connect-beyond-duckdb-postgresql-mysql-1.sql) | 10.4 CONNECT beyond DuckDB: PostgreSQL and MySQL | PostgreSQL |
| [`10.4-connect-beyond-duckdb-postgresql-mysql-2.sql`](ch10-duckdb-as-server-quack-connect/10.4-connect-beyond-duckdb-postgresql-mysql-2.sql) | 10.4 CONNECT beyond DuckDB: PostgreSQL and MySQL | PostgreSQL |
| [`10.5-securing-quack-server-1.sql`](ch10-duckdb-as-server-quack-connect/10.5-securing-quack-server-1.sql) | 10.5 Securing a Quack server | Quack |
| [`10.5-securing-quack-server-2.sql`](ch10-duckdb-as-server-quack-connect/10.5-securing-quack-server-2.sql) | 10.5 Securing a Quack server | Quack |
| [`10.lab-step-1-start-server.sql`](ch10-duckdb-as-server-quack-connect/10.lab-step-1-start-server.sql) | Hands-on lab | Quack |
| [`10.lab-step-2-query-client.sql`](ch10-duckdb-as-server-quack-connect/10.lab-step-2-query-client.sql) | Hands-on lab | Quack |
| [`10.lab-step-3-route-session-connect.sql`](ch10-duckdb-as-server-quack-connect/10.lab-step-3-route-session-connect.sql) | Hands-on lab |  |
| [`10.lab-step-4-write-two-clients.sql`](ch10-duckdb-as-server-quack-connect/10.lab-step-4-write-two-clients.sql) | Hands-on lab |  |
| [`10.lab-step-4-write-two-clients-part-2.sql`](ch10-duckdb-as-server-quack-connect/10.lab-step-4-write-two-clients-part-2.sql) | Hands-on lab | Quack |
| [`10.lab-step-5-run-one-off-query.sql`](ch10-duckdb-as-server-quack-connect/10.lab-step-5-run-one-off-query.sql) | Hands-on lab | Quack |
| [`10.lab-step-6-give-each-client-own-token.sql`](ch10-duckdb-as-server-quack-connect/10.lab-step-6-give-each-client-own-token.sql) | Hands-on lab | Quack |
| [`10.lab-step-7-stop-server.sql`](ch10-duckdb-as-server-quack-connect/10.lab-step-7-stop-server.sql) | Hands-on lab | Quack |

## Chapter 11: DuckLake: A Lakehouse Built on SQL

| File | Section | Notes |
| --- | --- | --- |
| [`11.2-creating-lake-choosing-catalog.sql`](ch11-ducklake-lakehouse-built-sql/11.2-creating-lake-choosing-catalog.sql) | 11.2 Creating a lake and choosing a catalog | DuckLake |
| [`11.3-snapshots-time-travel-change-feeds-1.sql`](ch11-ducklake-lakehouse-built-sql/11.3-snapshots-time-travel-change-feeds-1.sql) | 11.3 Snapshots, time travel and change feeds |  |
| [`11.3-snapshots-time-travel-change-feeds-2.sql`](ch11-ducklake-lakehouse-built-sql/11.3-snapshots-time-travel-change-feeds-2.sql) | 11.3 Snapshots, time travel and change feeds |  |
| [`11.3-snapshots-time-travel-change-feeds-3.sql`](ch11-ducklake-lakehouse-built-sql/11.3-snapshots-time-travel-change-feeds-3.sql) | 11.3 Snapshots, time travel and change feeds |  |
| [`11.3-snapshots-time-travel-change-feeds-4.sql`](ch11-ducklake-lakehouse-built-sql/11.3-snapshots-time-travel-change-feeds-4.sql) | 11.3 Snapshots, time travel and change feeds | DuckLake |
| [`11.4-schema-changes-partitioning-table-options-1.sql`](ch11-ducklake-lakehouse-built-sql/11.4-schema-changes-partitioning-table-options-1.sql) | 11.4 Schema changes, partitioning and table options |  |
| [`11.4-schema-changes-partitioning-table-options-2.sql`](ch11-ducklake-lakehouse-built-sql/11.4-schema-changes-partitioning-table-options-2.sql) | 11.4 Schema changes, partitioning and table options |  |
| [`11.5-small-files-data-inlining-compaction-1.sql`](ch11-ducklake-lakehouse-built-sql/11.5-small-files-data-inlining-compaction-1.sql) | 11.5 Small files: data inlining and compaction | DuckLake |
| [`11.5-small-files-data-inlining-compaction-2.sql`](ch11-ducklake-lakehouse-built-sql/11.5-small-files-data-inlining-compaction-2.sql) | 11.5 Small files: data inlining and compaction | DuckLake |
| [`11.5-small-files-data-inlining-compaction-3.sql`](ch11-ducklake-lakehouse-built-sql/11.5-small-files-data-inlining-compaction-3.sql) | 11.5 Small files: data inlining and compaction | DuckLake |
| [`11.lab-step-1-create-lake-load-orders.sql`](ch11-ducklake-lakehouse-built-sql/11.lab-step-1-create-lake-load-orders.sql) | Hands-on lab | DuckLake |
| [`11.lab-step-2-insert-few-late-orders.sql`](ch11-ducklake-lakehouse-built-sql/11.lab-step-2-insert-few-late-orders.sql) | Hands-on lab | DuckLake |
| [`11.lab-step-3-change-some-rows-travel-back.sql`](ch11-ducklake-lakehouse-built-sql/11.lab-step-3-change-some-rows-travel-back.sql) | Hands-on lab |  |
| [`11.lab-step-4-read-change-feed.sql`](ch11-ducklake-lakehouse-built-sql/11.lab-step-4-read-change-feed.sql) | Hands-on lab | DuckLake |
| [`11.lab-step-5-make-small-files-problem-then.sql`](ch11-ducklake-lakehouse-built-sql/11.lab-step-5-make-small-files-problem-then.sql) | Hands-on lab |  |
| [`11.lab-step-5-make-small-files-problem-then-part-2.sql`](ch11-ducklake-lakehouse-built-sql/11.lab-step-5-make-small-files-problem-then-part-2.sql) | Hands-on lab |  |
| [`11.lab-step-5-make-small-files-problem-then-part-3.sql`](ch11-ducklake-lakehouse-built-sql/11.lab-step-5-make-small-files-problem-then-part-3.sql) | Hands-on lab | DuckLake |
| [`11.lab-step-5-make-small-files-problem-then-part-4.sql`](ch11-ducklake-lakehouse-built-sql/11.lab-step-5-make-small-files-problem-then-part-4.sql) | Hands-on lab | DuckLake |
| [`11.lab-step-6-expire-clean-up.sql`](ch11-ducklake-lakehouse-built-sql/11.lab-step-6-expire-clean-up.sql) | Hands-on lab | DuckLake |

## Chapter 12: Iceberg, Delta and the Open Lakehouse

| File | Section | Notes |
| --- | --- | --- |
| [`12.2-reading-iceberg-tables-1.sql`](ch12-iceberg-delta-open-lakehouse/12.2-reading-iceberg-tables-1.sql) | 12.2 Reading Iceberg tables | cloud storage, Iceberg |
| [`12.2-reading-iceberg-tables-2.sql`](ch12-iceberg-delta-open-lakehouse/12.2-reading-iceberg-tables-2.sql) | 12.2 Reading Iceberg tables | cloud storage, Iceberg |
| [`12.3-rest-catalogs-attach-then-read-1.sql`](ch12-iceberg-delta-open-lakehouse/12.3-rest-catalogs-attach-then-read-1.sql) | 12.3 REST catalogs: attach, then read and write | Iceberg |
| [`12.3-rest-catalogs-attach-then-read-2.sql`](ch12-iceberg-delta-open-lakehouse/12.3-rest-catalogs-attach-then-read-2.sql) | 12.3 REST catalogs: attach, then read and write |  |
| [`12.3-rest-catalogs-attach-then-read-3.sql`](ch12-iceberg-delta-open-lakehouse/12.3-rest-catalogs-attach-then-read-3.sql) | 12.3 REST catalogs: attach, then read and write |  |
| [`12.3-rest-catalogs-attach-then-read-4.sql`](ch12-iceberg-delta-open-lakehouse/12.3-rest-catalogs-attach-then-read-4.sql) | 12.3 REST catalogs: attach, then read and write | MotherDuck, Iceberg |
| [`12.4-delta-lake-unity-catalog-1.sql`](ch12-iceberg-delta-open-lakehouse/12.4-delta-lake-unity-catalog-1.sql) | 12.4 Delta Lake and Unity Catalog | cloud storage, Delta |
| [`12.4-delta-lake-unity-catalog-2.sql`](ch12-iceberg-delta-open-lakehouse/12.4-delta-lake-unity-catalog-2.sql) | 12.4 Delta Lake and Unity Catalog | cloud storage, Delta |
| [`12.lab-part-a-step-1-write-delta-table.sql`](ch12-iceberg-delta-open-lakehouse/12.lab-part-a-step-1-write-delta-table.sql) | Hands-on lab | Delta |
| [`12.lab-part-a-step-2-append-december.sql`](ch12-iceberg-delta-open-lakehouse/12.lab-part-a-step-2-append-december.sql) | Hands-on lab | Delta |
| [`12.lab-part-a-step-3-try-update.sql`](ch12-iceberg-delta-open-lakehouse/12.lab-part-a-step-3-try-update.sql) | Hands-on lab |  |
| [`12.lab-part-b-step-1-attach-your-catalog.sql`](ch12-iceberg-delta-open-lakehouse/12.lab-part-b-step-1-attach-your-catalog.sql) | Hands-on lab | Iceberg |
| [`12.lab-part-b-step-2-create-load-change-table.sql`](ch12-iceberg-delta-open-lakehouse/12.lab-part-b-step-2-create-load-change-table.sql) | Hands-on lab | Iceberg |
| [`12.lab-part-b-step-3-time-travel-compare.sql`](ch12-iceberg-delta-open-lakehouse/12.lab-part-b-step-3-time-travel-compare.sql) | Hands-on lab |  |

## Chapter 13: MotherDuck Fundamentals

| File | Section | Notes |
| --- | --- | --- |
| [`13.3-connecting-md-1.sql`](ch13-motherduck-fundamentals/13.3-connecting-md-1.sql) | 13.3 Connecting with md: | MotherDuck |
| [`13.3-connecting-md-2.sh`](ch13-motherduck-fundamentals/13.3-connecting-md-2.sh) | 13.3 Connecting with md: | MotherDuck |
| [`13.3-connecting-md-3.py`](ch13-motherduck-fundamentals/13.3-connecting-md-3.py) | 13.3 Connecting with md: | MotherDuck |
| [`13.3-connecting-md-4.sql`](ch13-motherduck-fundamentals/13.3-connecting-md-4.sql) | 13.3 Connecting with md: | MotherDuck |
| [`13.4-dual-execution.sql`](ch13-motherduck-fundamentals/13.4-dual-execution.sql) | 13.4 Dual execution | MotherDuck |
| [`13.lab-step-1-create-organization-token.sh`](ch13-motherduck-fundamentals/13.lab-step-1-create-organization-token.sh) | Hands-on lab | MotherDuck |
| [`13.lab-step-2-copy-database.sql`](ch13-motherduck-fundamentals/13.lab-step-2-copy-database.sql) | Hands-on lab | MotherDuck |
| [`13.lab-step-3-see-where-queries-run.sql`](ch13-motherduck-fundamentals/13.lab-step-3-see-where-queries-run.sql) | Hands-on lab |  |
| [`13.lab-step-4-join-local-file-cloud.sql`](ch13-motherduck-fundamentals/13.lab-step-4-join-local-file-cloud.sql) | Hands-on lab | MotherDuck |
| [`13.lab-step-5-connect-python.py`](ch13-motherduck-fundamentals/13.lab-step-5-connect-python.py) | Hands-on lab | MotherDuck |

## Chapter 14: Storing and Sharing Data in MotherDuck

| File | Section | Notes |
| --- | --- | --- |
| [`14.1-native-storage-ducklake.sql`](ch14-storing-sharing-data-motherduck/14.1-native-storage-ducklake.sql) | 14.1 Native storage and DuckLake | MotherDuck, cloud storage, DuckLake |
| [`14.3-shares-1.sql`](ch14-storing-sharing-data-motherduck/14.3-shares-1.sql) | 14.3 Shares | MotherDuck |
| [`14.3-shares-2.sql`](ch14-storing-sharing-data-motherduck/14.3-shares-2.sql) | 14.3 Shares | MotherDuck |
| [`14.5-snapshots-point-time-restore-undrop-1.sql`](ch14-storing-sharing-data-motherduck/14.5-snapshots-point-time-restore-undrop-1.sql) | 14.5 Snapshots, point-in-time restore and UNDROP | MotherDuck |
| [`14.5-snapshots-point-time-restore-undrop-2.sql`](ch14-storing-sharing-data-motherduck/14.5-snapshots-point-time-restore-undrop-2.sql) | 14.5 Snapshots, point-in-time restore and UNDROP | MotherDuck |
| [`14.5-snapshots-point-time-restore-undrop-3.sql`](ch14-storing-sharing-data-motherduck/14.5-snapshots-point-time-restore-undrop-3.sql) | 14.5 Snapshots, point-in-time restore and UNDROP | MotherDuck |
| [`14.5-snapshots-point-time-restore-undrop-4.sql`](ch14-storing-sharing-data-motherduck/14.5-snapshots-point-time-restore-undrop-4.sql) | 14.5 Snapshots, point-in-time restore and UNDROP | MotherDuck |
| [`14.5-snapshots-point-time-restore-undrop-5.sql`](ch14-storing-sharing-data-motherduck/14.5-snapshots-point-time-restore-undrop-5.sql) | 14.5 Snapshots, point-in-time restore and UNDROP | MotherDuck |
| [`14.lab-step-1-load-files-your-laptop.sql`](ch14-storing-sharing-data-motherduck/14.lab-step-1-load-files-your-laptop.sql) | Hands-on lab | MotherDuck |
| [`14.lab-step-2-share-only-marts.sql`](ch14-storing-sharing-data-motherduck/14.lab-step-2-share-only-marts.sql) | Hands-on lab | MotherDuck |
| [`14.lab-step-2-share-only-marts-part-2.sql`](ch14-storing-sharing-data-motherduck/14.lab-step-2-share-only-marts-part-2.sql) | Hands-on lab | MotherDuck |
| [`14.lab-step-3-take-snapshot-then-make-mistake.sql`](ch14-storing-sharing-data-motherduck/14.lab-step-3-take-snapshot-then-make-mistake.sql) | Hands-on lab | MotherDuck |
| [`14.lab-step-4-compare-then-restore.sql`](ch14-storing-sharing-data-motherduck/14.lab-step-4-compare-then-restore.sql) | Hands-on lab | MotherDuck |
| [`14.lab-step-5-drop-undrop.sql`](ch14-storing-sharing-data-motherduck/14.lab-step-5-drop-undrop.sql) | Hands-on lab | MotherDuck |
| [`14.lab-step-5-drop-undrop-part-2.sql`](ch14-storing-sharing-data-motherduck/14.lab-step-5-drop-undrop-part-2.sql) | Hands-on lab | fragment |
| [`14.lab-step-6-create-ducklake-database.sql`](ch14-storing-sharing-data-motherduck/14.lab-step-6-create-ducklake-database.sql) | Hands-on lab | MotherDuck, DuckLake |

## Chapter 15: Ingestion and Pipelines with Flights

| File | Section | Notes |
| --- | --- | --- |
| [`15.1-what-flight-is.py`](ch15-ingestion-pipelines-flights/15.1-what-flight-is.py) | 15.1 What a Flight is | MotherDuck, cloud storage |
| [`15.2-creating-running-flight-1.sql`](ch15-ingestion-pipelines-flights/15.2-creating-running-flight-1.sql) | 15.2 Creating and running a Flight | MotherDuck |
| [`15.2-creating-running-flight-2.sql`](ch15-ingestion-pipelines-flights/15.2-creating-running-flight-2.sql) | 15.2 Creating and running a Flight | MotherDuck, spatial |
| [`15.3-watching-runs-flight-explainer-1.mmd`](ch15-ingestion-pipelines-flights/15.3-watching-runs-flight-explainer-1.mmd) | 15.3 Watching runs and the Flight Explainer |  |
| [`15.3-watching-runs-flight-explainer-2.py`](ch15-ingestion-pipelines-flights/15.3-watching-runs-flight-explainer-2.py) | 15.3 Watching runs and the Flight Explainer | MotherDuck |
| [`15.4-ingestion-partners-airbyte-dlt-estuary.py`](ch15-ingestion-pipelines-flights/15.4-ingestion-partners-airbyte-dlt-estuary.py) | 15.4 Ingestion partners: Airbyte, dlt and Estuary | MotherDuck, spatial |
| [`15.lab-step-1-create-target-table.sql`](ch15-ingestion-pipelines-flights/15.lab-step-1-create-target-table.sql) | Hands-on lab | MotherDuck |
| [`15.lab-step-2-write-flight.py`](ch15-ingestion-pipelines-flights/15.lab-step-2-write-flight.py) | Hands-on lab | MotherDuck |
| [`15.lab-step-3-create-run.sql`](ch15-ingestion-pipelines-flights/15.lab-step-3-create-run.sql) | Hands-on lab | MotherDuck, spatial |
| [`15.lab-step-3-create-run-part-2.sql`](ch15-ingestion-pipelines-flights/15.lab-step-3-create-run-part-2.sql) | Hands-on lab | MotherDuck, spatial |
| [`15.lab-step-4-break-find-break.sql`](ch15-ingestion-pipelines-flights/15.lab-step-4-break-find-break.sql) | Hands-on lab | MotherDuck |
| [`15.lab-step-5-schedule.sql`](ch15-ingestion-pipelines-flights/15.lab-step-5-schedule.sql) | Hands-on lab | MotherDuck |

## Chapter 16: Dashboards, BI and Data Apps

| File | Section | Notes |
| --- | --- | --- |
| [`16.1-choosing-path.sql`](ch16-dashboards-bi-data-apps/16.1-choosing-path.sql) | 16.1 Choosing a path | MotherDuck |
| [`16.3-bi-tools-through-postgres-endpoint.sh`](ch16-dashboards-bi-data-apps/16.3-bi-tools-through-postgres-endpoint.sh) | 16.3 BI tools through the Postgres endpoint and drivers | MotherDuck, PostgreSQL |
| [`16.5-embedded-analytics-duckdb-wasm.ts`](ch16-dashboards-bi-data-apps/16.5-embedded-analytics-duckdb-wasm.ts) | 16.5 Embedded analytics with DuckDB-Wasm | MotherDuck |
| [`16.lab-step-1-create-dashboard-view.sql`](ch16-dashboards-bi-data-apps/16.lab-step-1-create-dashboard-view.sql) | Hands-on lab | MotherDuck |
| [`16.lab-step-4-query-through-postgres-endpoint.sh`](ch16-dashboards-bi-data-apps/16.lab-step-4-query-through-postgres-endpoint.sh) | Hands-on lab | MotherDuck, PostgreSQL |

## Chapter 17: AI Functions Inside SQL

| File | Section | Notes |
| --- | --- | --- |
| [`17.1-prompt-language-models-query-1.sql`](ch17-ai-functions-inside-sql/17.1-prompt-language-models-query-1.sql) | 17.1 prompt(): language models in a query | MotherDuck |
| [`17.1-prompt-language-models-query-2.sql`](ch17-ai-functions-inside-sql/17.1-prompt-language-models-query-2.sql) | 17.1 prompt(): language models in a query | MotherDuck |
| [`17.2-prompt-jev-calibrated-answers-closed.sql`](ch17-ai-functions-inside-sql/17.2-prompt-jev-calibrated-answers-closed.sql) | 17.2 prompt_jev(): calibrated answers to closed questions | MotherDuck |
| [`17.3-embedding-semantic-search-1.sql`](ch17-ai-functions-inside-sql/17.3-embedding-semantic-search-1.sql) | 17.3 embedding() and semantic search | MotherDuck |
| [`17.3-embedding-semantic-search-2.sql`](ch17-ai-functions-inside-sql/17.3-embedding-semantic-search-2.sql) | 17.3 embedding() and semantic search | MotherDuck |
| [`17.4-vector-indexes-hnsw.sql`](ch17-ai-functions-inside-sql/17.4-vector-indexes-hnsw.sql) | 17.4 Vector indexes with HNSW |  |
| [`17.5-full-text-search-hybrid-search.sql`](ch17-ai-functions-inside-sql/17.5-full-text-search-hybrid-search.sql) | 17.5 Full-text search and hybrid search |  |
| [`17.6-rag-sql.sql`](ch17-ai-functions-inside-sql/17.6-rag-sql.sql) | 17.6 RAG in SQL | MotherDuck |
| [`17.lab-step-1-create-reviews.sql`](ch17-ai-functions-inside-sql/17.lab-step-1-create-reviews.sql) | Hands-on lab | MotherDuck |
| [`17.lab-step-2-extract-structured-facts.sql`](ch17-ai-functions-inside-sql/17.lab-step-2-extract-structured-facts.sql) | Hands-on lab | MotherDuck |
| [`17.lab-step-3-classify-probabilities.sql`](ch17-ai-functions-inside-sql/17.lab-step-3-classify-probabilities.sql) | Hands-on lab | MotherDuck |
| [`17.lab-step-4-embed-search-meaning.sql`](ch17-ai-functions-inside-sql/17.lab-step-4-embed-search-meaning.sql) | Hands-on lab | MotherDuck |
| [`17.lab-step-6-try-keyword-search-locally.sql`](ch17-ai-functions-inside-sql/17.lab-step-6-try-keyword-search-locally.sql) | Hands-on lab | MotherDuck |

## Chapter 18: Agents and MCP

| File | Section | Notes |
| --- | --- | --- |
| [`18.3-guides-business-context-agents.md`](ch18-agents-mcp/18.3-guides-business-context-agents.md) | 18.3 Guides: business context for agents | MotherDuck |

## Chapter 19: Security and Governance

| File | Section | Notes |
| --- | --- | --- |
| [`19.2-roles-1.sql`](ch19-security-governance/19.2-roles-1.sql) | 19.2 Roles | MotherDuck |
| [`19.2-roles-2.sql`](ch19-security-governance/19.2-roles-2.sql) | 19.2 Roles | MotherDuck |
| [`19.4-secure-views-row-column-level-1.sql`](ch19-security-governance/19.4-secure-views-row-column-level-1.sql) | 19.4 Secure views: row- and column-level security | MotherDuck |
| [`19.4-secure-views-row-column-level-2.sql`](ch19-security-governance/19.4-secure-views-row-column-level-2.sql) | 19.4 Secure views: row- and column-level security | fragment |
| [`19.5-tenant-isolation-session-context-1.sh`](ch19-security-governance/19.5-tenant-isolation-session-context-1.sh) | 19.5 Tenant isolation with session context | MotherDuck |
| [`19.5-tenant-isolation-session-context-2.sql`](ch19-security-governance/19.5-tenant-isolation-session-context-2.sql) | 19.5 Tenant isolation with session context | MotherDuck |
| [`19.lab-step-1-create-role-share-finance.sql`](ch19-security-governance/19.lab-step-1-create-role-share-finance.sql) | Hands-on lab | MotherDuck |
| [`19.lab-step-3-create-seller-portal-share.sql`](ch19-security-governance/19.lab-step-3-create-seller-portal-share.sql) | Hands-on lab | MotherDuck |
| [`19.lab-step-4-test-as-seller-42.sh`](ch19-security-governance/19.lab-step-4-test-as-seller-42.sh) | Hands-on lab | MotherDuck |
| [`19.lab-step-4-test-as-seller-42-part-2.sql`](ch19-security-governance/19.lab-step-4-test-as-seller-42-part-2.sql) | Hands-on lab |  |

## Chapter 20: Performance, Cost and Operations

| File | Section | Notes |
| --- | --- | --- |
| [`20.1-finding-slow-part.sql`](ch20-performance-cost-operations/20.1-finding-slow-part.sql) | 20.1 Finding the slow part |  |
| [`20.2-threads-memory-spilling.sql`](ch20-performance-cost-operations/20.2-threads-memory-spilling.sql) | 20.2 Threads, memory and spilling |  |
| [`20.4-cost-control-motherduck.sql`](ch20-performance-cost-operations/20.4-cost-control-motherduck.sql) | 20.4 Cost control in MotherDuck |  |
| [`20.6-operations-as-code-1.tf`](ch20-performance-cost-operations/20.6-operations-as-code-1.tf) | 20.6 Operations as code | MotherDuck |
| [`20.6-operations-as-code-2.yml`](ch20-performance-cost-operations/20.6-operations-as-code-2.yml) | 20.6 Operations as code | MotherDuck |
| [`20.lab-step-2-watch-spill.sql`](ch20-performance-cost-operations/20.lab-step-2-watch-spill.sql) | Hands-on lab |  |
| [`20.lab-step-3-make-zone-maps-work.sql`](ch20-performance-cost-operations/20.lab-step-3-make-zone-maps-work.sql) | Hands-on lab |  |
| [`20.lab-step-5-test-change-clone.sql`](ch20-performance-cost-operations/20.lab-step-5-test-change-clone.sql) | Hands-on lab | MotherDuck |
