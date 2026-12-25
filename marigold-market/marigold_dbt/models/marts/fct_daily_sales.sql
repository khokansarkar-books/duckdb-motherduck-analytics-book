-- models/marts/fct_daily_sales.sql
{{ config(materialized = 'incremental', unique_key = ['seller_id', 'order_date']) }}

SELECT seller_id, order_date, count(*) AS orders, sum(total_amount) AS revenue
FROM {{ ref('stg_orders') }}
{% if is_incremental() %}
WHERE order_date >= (SELECT max(order_date) - INTERVAL 3 DAY FROM {{ this }})
{% endif %}
GROUP BY ALL
