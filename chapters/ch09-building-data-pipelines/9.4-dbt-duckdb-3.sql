-- Mastering DuckDB and MotherDuck, Section 9.4 dbt with DuckDB
-- Listing 3 of 4 in this section, as printed in the book.
-- A dbt model (Jinja SQL): run it with dbt, not directly in DuckDB.

-- models/marts/fct_daily_sales.sql
{{ config(materialized = 'incremental', unique_key = ['seller_id', 'order_date']) }}

SELECT seller_id, order_date, count(*) AS orders, sum(total_amount) AS revenue
FROM {{ ref('stg_orders') }}
{% if is_incremental() %}
WHERE order_date >= (SELECT max(order_date) - INTERVAL 3 DAY FROM {{ this }})
{% endif %}
GROUP BY ALL
