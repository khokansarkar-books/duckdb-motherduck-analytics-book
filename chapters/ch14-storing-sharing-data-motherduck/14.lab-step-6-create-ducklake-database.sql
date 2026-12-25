-- Mastering DuckDB and MotherDuck, Section 14 Hands-on lab
-- Listing 8 of 8 in this lab, as printed in the book.
-- MotherDuck SQL: run it in a session connected to MotherDuck.
-- Needs: a MotherDuck account; the ducklake extension.

CREATE DATABASE marigold_events (TYPE DUCKLAKE);
CREATE TABLE marigold_events.main.order_events AS
SELECT order_id, 'viewed' AS event, now() AS event_at
FROM marigold_cloud.staging.orders USING SAMPLE 10000 ROWS;

SELECT e.event, count(*) AS events, sum(o.total_amount) AS order_value
FROM marigold_events.main.order_events AS e
JOIN marigold_cloud.staging.orders AS o USING (order_id)
GROUP BY ALL;
