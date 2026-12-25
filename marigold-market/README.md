# Marigold Market

The running project from *Mastering DuckDB and MotherDuck*. Marigold Market is a fictional plant marketplace with 400 sellers and a million orders. Each chapter's hands-on lab builds on the one before, so this folder runs them in book order and checks the results the book prints.

## Quick start

```bash
pip install -r requirements.txt
python run_all.py          # every local lab, Chapters 1 to 12 and 20
pytest tests               # the same labs, with checks on every printed number
```

| Command | What it does |
| --- | --- |
| `python run_all.py` | Runs every local lab in order and prints each statement and its result |
| `python run_all.py --chapter 9` | Runs one chapter's lab; earlier labs run quietly first to build its inputs |
| `python run_all.py --quick` | Skips the Chapter 20 lab, which builds a 50-million-row table |
| `python run_all.py --quiet` | Prints only the chapter headings |
| `QUICK=1 pytest tests` | The tests without Chapter 20 |

Each run deletes and recreates `work/`, then works inside it. That is where `orders.parquet`, `marigold.duckdb`, the order lake, the SQLite seller portal and the DuckLake files end up.

## What is here

| Path | Chapter | Runs in |
| --- | --- | --- |
| `labs/ch01-lab.sql` | 1 · Your first query on a file | `run_all.py` (in memory) |
| `labs/ch02-lab.sql`, `ch02_read_from_python.py` | 2 · Build the first Marigold database | `run_all.py`; the Python file by hand |
| `labs/ch03-lab.sql` | 3 · Look inside marigold.duckdb | `run_all.py` |
| `labs/ch04-lab.sql` | 4 · Answer Marigold questions with friendly SQL | `run_all.py` |
| `labs/ch05-lab.sql` | 5 · The product catalog, events and zones | `run_all.py` |
| `labs/ch06-lab.sql` | 6 · Partitioned order exports and a messy CSV | `run_all.py` |
| `labs/ch07-lab.sql` | 7 · A seller portal database, joined and synced | `run_all.py` |
| `labs/ch08_features.py` | 8 · Demand-forecast features in Python | `run_all.py` |
| `labs/ch09-lab.sql` | 9 · A layered Marigold pipeline in SQL | `run_all.py` |
| `labs/ch10_quack_lab.py` | 10 · Serve Marigold to several clients | `run_all.py` |
| `labs/ch11-lab.sql` | 11 · Marigold's order lake | `run_all.py` |
| `labs/ch12-lab.sql` | 12 · Delta locally (Part A) | `run_all.py`, DuckDB 2.0.1 or later |
| `labs/ch20-lab.sql` | 20 · Tune, measure and automate | `run_all.py` |
| `marigold_dbt/` | 9.4 · The dbt project | `dbt build`, see below |
| `cloud/` | 12 Part B, 13 to 17, 19, 20 Step 5 | By hand, with MotherDuck or an Iceberg catalog |
| `tests/` | All | `pytest` |

Where the project differs from the printed listing, the line carries an `ERRATA` comment; [`../ERRATA.md`](../ERRATA.md) explains each one. A statement with an `expect-error` comment is meant to fail, as the book shows, and the runner checks that it does.

## The dbt project

Install `dbt-duckdb`, build the Chapter 9 tables, then build from the work folder:

```bash
pip install dbt-duckdb
python run_all.py --chapter 9 --quiet
cd work
dbt build --project-dir ../marigold_dbt --profiles-dir ../marigold_dbt
```

The project builds into its own file, `marigold_dbt.duckdb`, and attaches `marigold.duckdb` read-only as its source. That keeps the dbt models apart from the tables the Chapter 9 lab made by hand. The `cloud` target in `profiles.yml` builds into MotherDuck instead.

## The cloud labs

The files in `cloud/` are not run by the runner or the tests. They need a MotherDuck account (Chapters 13 to 17, 19 and 20 Step 5) or an Iceberg REST catalog (Chapter 12 Part B). Open each one, replace the `<placeholders>` and run it in a session connected to MotherDuck, as the chapter describes.

Keep your MotherDuck token in the `motherduck_token` environment variable. Never write it into these files.

## Requirements

- Python 3.10 or later and DuckDB 2.0.1 or later
- Internet access on first run, for DuckDB's `spatial`, `sqlite`, `quack`, `ducklake` and `delta` extensions
- About 2 GB of free disk for the full run (the Chapter 20 database is close to 900 MB); `--quick` needs under 100 MB
