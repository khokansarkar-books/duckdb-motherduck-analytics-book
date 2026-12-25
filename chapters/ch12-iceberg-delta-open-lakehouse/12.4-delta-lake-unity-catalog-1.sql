-- Mastering DuckDB and MotherDuck, Section 12.4 Delta Lake and Unity Catalog
-- Listing 1 of 2 in this section, as printed in the book.
-- Needs: cloud object storage and credentials; the delta extension.

SELECT count(*) FROM delta_scan('s3://group-lake/marketing/campaign_clicks');
