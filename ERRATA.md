# Errata

Corrections to *Mastering DuckDB and MotherDuck* (January 2027 edition).

The files in [`chapters/`](chapters/) stay exactly as printed. The corrected code is in [`marigold-market/`](marigold-market/), and every change there carries an `ERRATA` comment. Each entry below gives the section, what goes wrong, and the fix.

Found something else? [Open an issue](https://github.com/khokansarkar-books/duckdb-motherduck-analytics-book/issues) with the section number, your DuckDB version and the error message.

## Code corrections

### 6.lab, Step 6 · Load the good rows and keep the bad ones

**Problem.** `joined_on` is not in `types`, so the sniffer reads it as `VARCHAR` (the impossible date `30/02/2026` stops it from choosing `DATE`). The bad date then loads as text: `sellers_ext` has 4 rows and `reject_errors` has only 1 line, not the 3 rows and 2 rejects the book shows.

**Fix.** Add the column to `types`:

```sql
types = {'seller_id': 'INTEGER', 'rating': 'DECIMAL(3, 1)', 'joined_on': 'DATE'},
```

With it you get the 3 rows and the 2 rejects (`CAST` and `TOO MANY COLUMNS`) as printed.

### 7.lab, Step 5 · Sync only what changed

**Problem.** SQLite has no timestamp type, so `portal.products.updated_at` comes back as `VARCHAR`, and the comparison fails with *Cannot compare values of type VARCHAR and type TIMESTAMP*.

**Fix.** Cast the SQLite column:

```sql
WHERE updated_at::TIMESTAMP > (SELECT max(updated_at) FROM products_local)
```

### 10.lab, Step 3 · Route a session with CONNECT

**Problem.** While a session is `CONNECT`-ed, `FROM mg.query('SELECT current_database()')` fails with *Table Function with name query does not exist*, because every statement in the session is already sent to the server.

**Fix.** Ask directly. It runs on the server and returns `marigold`:

```sql
CONNECT mg;
SELECT count(*) FROM staging.orders;
SELECT current_database();   -- marigold: the statement runs on the server
DISCONNECT;
SELECT current_database();   -- memory: you are back home
```

### 11.lab, Step 4 · Read the change feed

**Problem.** The snapshot range of `ducklake_table_changes` includes its start. Starting at `load_snap` also returns the initial load: one million `insert` rows.

**Fix.** Start one snapshot later:

```sql
SELECT change_type, count(*)
FROM ducklake_table_changes('lake', 'main', 'orders',
                            getvariable('load_snap') + 1, getvariable('change_snap'))
GROUP BY ALL;
```

The result has four change types, not two (see the Section 11.3 entry below):

| change_type | count |
| --- | ---: |
| insert | 5 |
| update_preimage | 205 |
| update_postimage | 205 |
| delete | 5 |

The sentence after the listing should read: *You see inserts for the 5 late orders, a pre-image and a post-image for each of seller 7's changed December orders, and deletes for the 5 late orders.*

### 11.lab, Step 5 · Make the small-files problem

**Clarification.** "Run it 20 times" means running the `INSERT` 20 times. The project lab repeats it 20 times, then checks `SELECT count(*) FROM lake.order_events;` (20,005 rows in 20 files before the merge, 1 file after).

### 12.lab, Part A, Step 1 · Write a Delta table

**Problem.** In a fresh session, `COPY … TO 'delta_daily_sales' (FORMAT delta)` fails with *Copy Function with name delta does not exist!* DuckDB autoloads the `delta` extension for `delta_scan` and `ATTACH … (TYPE delta)`, but not for the `COPY` format.

**Fix.** Load the extension first:

```sql
INSTALL delta;
LOAD delta;
```

Tested on DuckDB 2.0.1 in CI.

## Text corrections

### 5.lab, Step 5 · Storage info for the VARIANT column

`column_path` in `pragma_storage_info` shows numeric positions (for example `[1, 2, 1, 2]`), not field names. The shredded fields do appear as typed segments (`VARCHAR`, `BIGINT`), which is the point of the step.

### 9.3 · Triggers

The sentence *"including one made by the `MERGE` in Chapter 7"* is wrong. DuckDB 2.0 refuses `MERGE INTO` (and `INSERT … ON CONFLICT`) on a table that has a trigger: *MERGE INTO is not supported on tables with triggers*. Add this to the list of trigger limits that follows, and drop the trigger before running a `MERGE` sync.

### 9.lab, Step 4 · A seller moves country

In the lab data, seller 42 is in the **US** (countries cycle by `seller_id % 5`), not India. Figure 9.3 shows the same kind of move with an Indian seller; in the lab, seller 42 moves from the US to the UK. The code is unaffected.

### 11.3 · The change feed

`change_type` is one of `insert`, `delete`, `update_preimage` and `update_postimage`. An `UPDATE` appears as a pre-image and a post-image of the same row, not as a delete and an insert.

## What was added to the project

These pieces are not in the book; they make the labs run end to end.

- **8.lab**: Steps 2 to 5 are assembled into one script, [`ch08_features.py`](marigold-market/labs/ch08_features.py).
- **9.lab, Step 6**: the guard tests carry `expect-error` comments, and the runner checks that each one fails. A `DELETE` of the test order and a re-check were added so the fact table stays clean.
- **10.lab**: the server and three clients run in one Python process, [`ch10_quack_lab.py`](marigold-market/labs/ch10_quack_lab.py), with asserts for the 1,000 and 500 events.
- **12.lab**: Part A runs locally; the `UPDATE` is marked `expect-error`. Part B needs an Iceberg REST catalog and is in [`cloud/`](marigold-market/cloud/).
- **20.lab**: Step 1 runs the Section 20.1 `EXPLAIN ANALYZE` query. Step 5 needs MotherDuck and is in [`cloud/`](marigold-market/cloud/).
- **dbt**: the Section 9.4 project is complete in [`marigold_dbt/`](marigold-market/marigold_dbt/), with the staging models, `dim_sellers`, the source definition and a `generate_schema_name` macro. It builds into its own file and attaches `marigold.duckdb` read-only, so it does not clash with the Chapter 9 lab's tables.

## What was tested

Tested in December 2026 on Linux:

- Every local lab (Chapters 1 to 12 and 20) with **DuckDB 2.0.0** and the official extension packages (`spatial`, `sqlite`, `quack`, `ducklake`, `delta`, `postgres`, `httpfs` and others); and every local lab again on **DuckDB 2.0.1** in GitHub Actions, including the Chapter 12 Delta `COPY`, which needs 2.0.1
- All printed SQL parsed by DuckDB, all Python and YAML parsed
- The Section 7.1, 7.2, 7.4 and 10.4 PostgreSQL listings against PostgreSQL 16
- The dbt project with dbt-core 1.12 and dbt-duckdb 1.12 (8 checks pass, and again on a rerun)
- More than 100 section listings run one by one against the lab database

## What was not tested

- The MotherDuck chapters (13 to 19) and the MotherDuck parts of Chapters 12 and 20. They are in `cloud/` and need an account.
- Iceberg REST catalogs, S3, GCS and Azure storage, ODBC and MySQL
- The Node.js listing (Section 2.4) and the DuckDB-Wasm listing (Section 16.5)
