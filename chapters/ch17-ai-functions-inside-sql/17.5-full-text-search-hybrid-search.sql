-- Mastering DuckDB and MotherDuck, Section 17.5 Full-text search and hybrid search
-- Listing 1 of 1 in this section, as printed in the book.

INSTALL fts; LOAD fts;
PRAGMA create_fts_index('reviews', 'review_id', 'body', stemmer = 'porter', incremental = 1);

SELECT review_id, body, score
FROM (SELECT *, fts_main_reviews.match_bm25(review_id, 'monstera deliciosa') AS score FROM reviews)
WHERE score IS NOT NULL
ORDER BY score DESC;
