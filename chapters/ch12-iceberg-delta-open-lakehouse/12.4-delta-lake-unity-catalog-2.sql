-- Mastering DuckDB and MotherDuck, Section 12.4 Delta Lake and Unity Catalog
-- Listing 2 of 2 in this section, as printed in the book.
-- Needs: cloud object storage and credentials; the delta extension.

ATTACH 's3://group-lake/marketing/campaign_clicks' AS campaign_clicks (TYPE delta);
FROM campaign_clicks LIMIT 5;
