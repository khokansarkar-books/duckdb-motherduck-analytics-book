<div align="center">

<a href="https://www.amazon.com/dp/B0HWZZ7B24"><img src="docs/images/cover.jpg" alt="Mastering DuckDB and MotherDuck book cover" width="300"></a>

# Mastering DuckDB and MotherDuck

**The Complete Guide to In-Process Analytics, Data Engineering, Lakehouse Architecture, and AI Applications**

Companion code for the book by **Khokan Sarkar** · January 2027 edition · Data & AI Mastering Series, Book 3

[**Kindle eBook**](https://www.amazon.com/dp/B0HWZZ7B24) · [**Paperback**](https://www.amazon.com/dp/B0HX1FBHD9)

</div>

---

## About the book

DuckDB is a full analytical database that runs inside your own program: no server, nothing to tune. It reads CSV, Parquet and JSON files where they are and answers in seconds. MotherDuck takes the same engine to the cloud, so a team can share data, run pipelines, and serve dashboards and AI agents without leaving DuckDB's SQL.

The book follows **Marigold Market**, a fictional plant marketplace with 400 sellers, from a few files on a laptop to tested pipelines, an open lakehouse and shared cloud databases. It is written for DuckDB 2.0.1 LTS and MotherDuck as of December 2026.

## What you will build

- A one-million-order Parquet file you query in place (Chapter 1), then a persistent `marigold.duckdb` database (Chapter 2)
- Friendly SQL answers, nested types, `VARIANT` events and spatial delivery zones (Chapters 4 and 5)
- A hive-partitioned order lake and a messy CSV loaded without losing the bad rows (Chapter 6)
- A seller portal in SQLite, joined with Parquet and synced with `MERGE INTO` (Chapter 7)
- Seller features with DuckDB, Polars and the appender (Chapter 8)
- A layered pipeline with a Type 2 dimension, constraints, quality checks, an audit trigger and a dbt project (Chapter 9)
- A Quack server that several clients read and write at once (Chapter 10)
- A DuckLake order lake with time travel, a change feed and compaction, and a Delta table (Chapters 11 and 12)
- MotherDuck databases, shares, Flights, dashboards, AI functions and secure views (Chapters 13 to 19)
- Spills, zone maps and a clone for testing changes (Chapter 20)

<p align="center">
  <img src="docs/images/figure-1.4-stack.png" alt="The DuckDB and MotherDuck stack" width="760"><br>
  <em>Figure 1.4 · The DuckDB and MotherDuck stack: sources, engine, storage and users</em>
</p>

<p align="center">
  <img src="docs/images/figure-9.1-pipeline-layers.png" alt="Pipeline layers: raw, staging and marts" width="760"><br>
  <em>Figure 9.1 · Marigold's pipeline layers: raw, staging and marts</em>
</p>

<p align="center">
  <img src="docs/images/figure-11.1-ducklake.png" alt="DuckLake architecture" width="760"><br>
  <em>Figure 11.1 · DuckLake architecture: a SQL catalog plus Parquet files</em>
</p>

<p align="center"><b>Get the book:</b> <a href="https://www.amazon.com/dp/B0HWZZ7B24">Kindle eBook</a> · <a href="https://www.amazon.com/dp/B0HX1FBHD9">Paperback</a></p>

---

## What is in this repository

| Folder | What it holds |
| --- | --- |
| [`chapters/`](chapters/) | All 290 listings exactly as printed, one file each, named by section number, with an [index](chapters/README.md) |
| [`marigold-market/`](marigold-market/) | The running project: every hands-on lab assembled into runnable files, a runner, tests and the dbt project |
| [`marigold-market/labs/`](marigold-market/labs/) | The local labs (Chapters 1 to 12 and 20) |
| [`marigold-market/cloud/`](marigold-market/cloud/) | The MotherDuck and catalog labs (Chapters 12 Part B, 13 to 17, 19 and 20), run by hand |
| [`marigold-market/marigold_dbt/`](marigold-market/marigold_dbt/) | The Section 9.4 dbt project, complete |
| [`ERRATA.md`](ERRATA.md) | Corrections to printed listings, pieces added, and what was and was not tested |

## Requirements

- Python 3.10 or later
- `pip install -r marigold-market/requirements.txt` (DuckDB 2.0.1 or later, Polars, pandas, PyArrow)
- An internet connection on first run: DuckDB installs the `spatial`, `sqlite`, `quack`, `ducklake` and `delta` extensions automatically
- About 2 GB of free disk (the Chapter 20 lab builds a 50-million-row table)
- Optional: the DuckDB CLI, to run the labs by hand as the book does; `dbt-duckdb`, for the dbt project; a MotherDuck account for Chapters 13 to 19

## Run it

```bash
git clone https://github.com/khokansarkar-books/duckdb-motherduck-analytics-book.git
cd duckdb-motherduck-analytics-book/marigold-market
pip install -r requirements.txt

python run_all.py            # every local lab in book order, about 20 seconds
python run_all.py --chapter 9   # one chapter; earlier labs run quietly first
pytest tests                 # run the labs and check the results the book prints
```

Everything is written to `marigold-market/work/`. Each run starts from an empty folder, because the labs build on each other exactly as in the book.

To follow a lab by hand, as the book does, open the DuckDB CLI in the work folder and run the lab file, or paste it step by step:

```bash
cd marigold-market/work
duckdb marigold.duckdb < ../labs/ch06-lab.sql
```

### Expected results

The tests check the numbers the book prints, among them: 1,000,000 orders; the ASOF join prices (none, 10.00, 12.00, 11.00); 12 month folders in the order lake; three valid sellers and two rejected lines from the messy CSV; 2,030 products after the sync; seller 42 split across two countries; five audit rows; 1,000 `checkout` and 500 `search` events through the Quack server; 20 small DuckLake files and 20,005 rows, compacted to one file.

### Clean up

Delete `marigold-market/work/`. Nothing else is written outside the repository, except DuckDB's extension cache in `~/.duckdb`.

## On the website

- [Posts from this book](https://khokansarkar-books.github.io/books/duckdb-motherduck-analytics/#posts): short, practical fixes for real problems

## Also in the Data & AI Mastering Series

- *Mastering ClickHouse* · [Kindle](https://www.amazon.com/dp/B0HW34T51Z)
- *Mastering Microsoft Fabric and Fabric IQ* · [Kindle](https://www.amazon.com/dp/B0HW2NZ1LL)
- *Mastering Enterprise Ontology and Knowledge Graphs* · [Kindle](https://www.amazon.com/dp/B0HX15Z84L) · [Paperback](https://www.amazon.com/dp/B0HX14B4NF)

[All books by Khokan Sarkar on Amazon](https://www.amazon.com/s?k=Khokan+Sarkar+Mastering)

## Licence and trademarks

The code in this repository is under the [MIT licence](LICENSE). The book's text, diagrams and cover, including everything in `docs/images/`, are © Khokan Sarkar, all rights reserved.

DuckDB, DuckLake, MotherDuck and Amazon Web Services are trademarks of their owners. This is an independent project, not affiliated with or endorsed by the DuckDB Foundation, DuckLabs, MotherDuck or Amazon Web Services.

Found a problem? [Open an issue](https://github.com/khokansarkar-books/duckdb-motherduck-analytics-book/issues) with the section number and the error message.
