"""Run every local lab once, then check the results the book prints.

    pytest tests                 # all local labs, including Chapter 20 (about 20 s)
    QUICK=1 pytest tests         # skip the 50-million-row Chapter 20 lab
"""
import datetime
import os
import sys
from decimal import Decimal

import duckdb
import pytest

HERE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, HERE)
import run_all  # noqa: E402

QUICK = bool(os.environ.get('QUICK'))


@pytest.fixture(scope='session')
def db():
    argv = ['--quiet'] + (['--quick'] if QUICK else [])
    run_all.main(argv)
    con = duckdb.connect(os.path.join(run_all.WORK, 'marigold.duckdb'), read_only=True)
    yield con
    con.close()


def one(con, sql):
    return con.execute(sql).fetchall()[0][0]


def test_ch02_sellers(db):
    assert one(db, "SELECT count(*) FROM sellers") == 400
    types = dict(db.execute("SELECT column_name, column_type FROM (DESCRIBE sellers)").fetchall())
    assert types['joined_on'] == 'DATE' and types['seller_id'] == 'BIGINT'


def test_ch03_orders_and_storage_version(db):
    assert one(db, "SELECT count(*) FROM orders_tbl") == 1_000_000
    assert one(db, "SELECT count(*) FROM orders_shuffled") == 1_000_000
    tags = one(db, "SELECT tags FROM duckdb_databases() WHERE database_name = 'marigold'")
    assert tags['storage_version'].startswith('v2.0')


def test_ch04_friendly_sql(db):
    # Step 5: A has no price; B, C and D get 10.00, 12.00 and 11.00
    rows = db.execute("""
        SELECT o.order_id, p.price FROM product_orders AS o
        ASOF LEFT JOIN prices AS p ON o.product_id = p.product_id AND o.order_date >= p.valid_from
        ORDER BY o.order_id""").fetchall()
    assert rows == [('A', None), ('B', Decimal('10.00')), ('C', Decimal('12.00')), ('D', Decimal('11.00'))]
    # Step 6: the two counts add up to one million
    assert one(db, "SELECT (SELECT count(*) FROM order_lines) + (SELECT count(*) FROM cancelled_lines)") == 1_000_000


def test_ch05_nested_variant_spatial(db):
    assert one(db, "SELECT count(*) FROM products") == 1000
    shapes = {r[0] for r in db.execute("SELECT DISTINCT variant_typeof(data) FROM events").fetchall()}
    assert shapes == {'OBJECT(ms, page, type)', 'OBJECT(ms, page, qty, type)'}
    db.execute("LOAD spatial")
    zones = dict(db.execute("""
        SELECT coalesce(z.zone_name, 'outside'), count(*) FROM sellers_geo AS s
        LEFT JOIN delivery_zones AS z ON s.location && z.area AND ST_Contains(z.area, s.location)
        GROUP BY ALL""").fetchall())
    assert set(zones) == {'East', 'West', 'outside'} and sum(zones.values()) == 80


def test_ch06_files(db):
    os.chdir(run_all.WORK)
    months = db.execute("SELECT DISTINCT regexp_extract(file, 'month=(\\d+)', 1)::INT AS m "
                        "FROM glob('orders_lake/**/*.parquet') ORDER BY m").fetchall()
    assert [m[0] for m in months] == list(range(1, 13))
    files = db.execute("""SELECT DISTINCT filename FROM read_parquet('orders_lake/*/*/*.parquet',
        hive_partitioning = true, filename = true) WHERE year = 2026 AND month = 12""").fetchall()
    assert files and all('month=12' in f[0] for f in files)
    # Step 6: three valid sellers, seller 9's rating NULL
    rows = db.execute("SELECT seller_id, joined_on, rating FROM sellers_ext ORDER BY seller_id").fetchall()
    assert [r[0] for r in rows] == [7, 9, 21] and rows[1][2] is None
    assert rows[0][1] == datetime.date(2025, 11, 3)


def test_ch07_sync(db):
    # Step 5: 2,000 original, minus 20 discontinued, plus 50 new
    assert one(db, "SELECT count(*) FROM products_local") == 2030


def test_ch08_features(db):
    assert one(db, "SELECT count(*) FROM seller_daily_features") == 29_200
    assert one(db, "SELECT count(*) FROM feature_runs") == 1


def test_ch09_pipeline(db):
    assert one(db, "SELECT count(*) FROM staging.orders") == 1_000_000
    history = db.execute("SELECT country, is_current FROM marts.dim_sellers "
                         "WHERE seller_id = 42 ORDER BY valid_from").fetchall()
    assert len(history) == 2 and history[1] == ('GB', True)
    split = dict(db.execute("SELECT country, sum(revenue) FROM marts.fct_daily_sales "
                            "WHERE seller_id = 42 GROUP BY ALL").fetchall())
    assert 'GB' in split and len(split) == 2
    assert one(db, "SELECT count(*) FROM price_audit") == 5


def test_ch10_quack(db):
    rows = dict(db.execute("SELECT service, count(*) FROM app_events GROUP BY ALL").fetchall())
    assert rows == {'checkout': 1000, 'search': 500}


def test_ch11_ducklake(db):
    con = duckdb.connect()
    os.chdir(run_all.WORK)
    con.execute("ATTACH 'ducklake:marigold_lake.ducklake' AS lake (DATA_PATH 'lake_data/')")
    assert one(con, "SELECT count(*) FROM lake.order_events") == 20_005
    assert one(con, "SELECT file_count FROM ducklake_table_info('lake') WHERE table_name = 'order_events'") == 1
    assert one(con, "SELECT count(*) FROM lake.orders") == 1_000_000
    con.close()


@pytest.mark.skipif(tuple(int(x) for x in duckdb.__version__.split('.')[:3]) < (2, 0, 1),
                    reason='COPY ... (FORMAT delta) needs DuckDB 2.0.1')
def test_ch12_delta(db):
    os.chdir(run_all.WORK)
    con = duckdb.connect()
    count, last = con.execute("SELECT count(*), max(order_date) FROM delta_scan('delta_daily_sales')").fetchall()[0]
    assert count == one(db, "SELECT count(*) FROM marts.fct_daily_sales")
    assert last == datetime.date(2026, 12, 31)
    con.close()


@pytest.mark.skipif(QUICK, reason='QUICK=1 skips the Chapter 20 lab')
def test_ch20_big_tables(db):
    assert one(db, "SELECT count(*) FROM big") == 50_000_000
    assert one(db, "SELECT count(*) FROM big_sorted") == 50_000_000
