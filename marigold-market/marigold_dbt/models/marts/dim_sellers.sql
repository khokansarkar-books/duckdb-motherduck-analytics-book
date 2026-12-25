-- Current sellers. The Type 2 history of Section 9.2 would use a dbt snapshot;
-- this model keeps one row per seller, which is what the tests need.
SELECT seller_id, seller_name, country
FROM {{ ref('stg_sellers') }}
