SELECT seller_id::INTEGER AS seller_id,
       trim(seller_name) AS seller_name,
       country
FROM {{ source('raw', 'sellers') }}
