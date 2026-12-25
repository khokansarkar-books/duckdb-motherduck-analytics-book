-- Chapter 19 hands-on lab: Security and Governance
-- Mastering DuckDB and MotherDuck, January 2027 edition. Companion code, MIT licence.
-- Needs: a MotherDuck account (a free account is enough for most steps) and the
-- marigold.duckdb database from the local labs. Run each step by hand in the DuckDB CLI.
-- Replace any <placeholders> first. Not tested by run_all.py (needs a cloud account).


-- Step 1. Create a role and a Share for finance.
-- ------------------------------------------------------------
CREATE ROLE finance;
GRANT ROLE explorer TO ROLE finance;

CREATE SHARE finance_marts FROM marigold_cloud (ACCESS RESTRICTED, INCLUDE_PATTERN 'marts.*');
GRANT READ ON SHARE finance_marts TO ROLE finance;


-- Step 3. Create the seller portal Share.
-- ------------------------------------------------------------
GRANT READ ON SHARE seller_portal TO USER seller_portal_app;


-- Step 4. Test as seller 42.
-- ------------------------------------------------------------
-- (shell) export motherduck_token='<seller_portal_app token>'
-- (shell) duckdb 'md:?session_context.seller_id=42'

ATTACH '<seller_portal share URL>' AS portal;
SELECT count(*) AS days, count(DISTINCT seller_id) AS sellers, sum(revenue) AS revenue
FROM portal.marts.fct_daily_sales;
DESCRIBE portal.marts.fct_daily_sales;

