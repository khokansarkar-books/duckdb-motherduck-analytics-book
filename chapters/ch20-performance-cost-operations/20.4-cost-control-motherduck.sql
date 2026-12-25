-- Mastering DuckDB and MotherDuck, Section 20.4 Cost control in MotherDuck
-- Listing 1 of 1 in this section, as printed in the book.

-- Duckling hours by size over the last 30 days (closest to the bill)
SELECT duckling_size,
       round(sum(uptime_seconds * duckling_size_multiplier) / 3600, 2) AS duckling_hours,
       sum(queries) AS queries
FROM md_information_schema.compute_usage
GROUP BY ALL ORDER BY duckling_hours DESC;

-- The 10 slowest queries this week, with spills
SELECT instance_type, execution_time, round(bytes_spilled_to_disk / 1e9, 2) AS spilled_gb,
       left(query_text, 120) AS query
FROM md_information_schema.query_history
WHERE start_time >= now() - INTERVAL 7 DAY
ORDER BY execution_time DESC LIMIT 10;

-- Storage per database
FROM md_information_schema.storage_info;
