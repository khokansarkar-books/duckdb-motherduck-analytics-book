-- One cleaned model per source: typed order rows from the raw lake.
SELECT order_id,
       seller_id::INTEGER AS seller_id,
       order_date,
       total_amount::DECIMAL(10, 2) AS total_amount
FROM {{ source('raw', 'orders') }}
WHERE total_amount >= 0
