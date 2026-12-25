-- Mastering DuckDB and MotherDuck, Section 17.1 prompt(): language models in a query
-- Listing 1 of 2 in this section, as printed in the book.
-- Needs: a MotherDuck account.

SELECT review_id, prompt('Summarize in five words: ' || body) AS summary
FROM marigold_cloud.main.reviews
LIMIT 3;
