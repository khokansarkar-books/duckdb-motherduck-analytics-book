-- Mastering DuckDB and MotherDuck, Section 19.4 Secure views: row- and column-level security
-- Listing 1 of 2 in this section, as printed in the book.
-- MotherDuck SQL: run it in a session connected to MotherDuck.
-- Needs: a MotherDuck account.

CREATE SHARE seller_portal FROM marigold_cloud (ACCESS RESTRICTED)
WITH
    SECURE VIEW REPLACES marts.fct_daily_sales AS (
        SELECT order_date, seller_id, orders, revenue          -- country left out
        FROM marts.fct_daily_sales
        WHERE is_role_in_session('finance')
           OR seller_id = TRY_CAST(session_context('seller_id') AS INTEGER)
    );
