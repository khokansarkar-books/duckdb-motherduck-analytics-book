-- Chapter 20 hands-on lab, Step 5: test a change on a clone.
-- Mastering DuckDB and MotherDuck, January 2027 edition. Companion code, MIT licence.
-- Needs: a MotherDuck account and the marigold_cloud database from Chapter 13.
-- For Step 4, run the three system-view queries from Section 20.4
-- (chapters/ch20-performance-cost-operations/20.4-*.sql) in marigold_cloud.
-- Not tested by run_all.py (needs a cloud account).

ATTACH 'md:';
CREATE OR REPLACE DATABASE marigold_ci FROM marigold_cloud;

