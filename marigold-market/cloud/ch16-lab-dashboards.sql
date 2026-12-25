-- Chapter 16 hands-on lab: Dashboards, BI and Data Apps
-- Mastering DuckDB and MotherDuck, January 2027 edition. Companion code, MIT licence.
-- Needs: a MotherDuck account (a free account is enough for most steps) and the
-- marigold.duckdb database from the local labs. Run each step by hand in the DuckDB CLI.
-- Replace any <placeholders> first. Not tested by run_all.py (needs a cloud account).


-- Step 1. Create the dashboard view.
-- ------------------------------------------------------------
SELECT country, sum(revenue) AS revenue
FROM marigold_cloud.marts.v_seller_daily
GROUP BY ALL ORDER BY revenue DESC;


-- Step 4. Query through the Postgres endpoint.
-- ------------------------------------------------------------
-- (shell) PGPASSWORD=$motherduck_token psql \
-- (shell)   -h pg.us-east-1-aws.motherduck.com -p 5432 -U postgres \
-- (shell)   "dbname=marigold_cloud sslmode=verify-full sslrootcert=system" \
-- (shell)   -c "SELECT country, sum(revenue) AS revenue FROM marts.v_seller_daily GROUP BY ALL"

