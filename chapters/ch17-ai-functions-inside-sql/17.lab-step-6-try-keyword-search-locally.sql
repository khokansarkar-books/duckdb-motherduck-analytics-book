-- Mastering DuckDB and MotherDuck, Section 17 Hands-on lab
-- Listing 5 of 5 in this lab, as printed in the book.
-- Needs: a MotherDuck account.

ATTACH 'md:';
CREATE TABLE reviews AS SELECT review_id, product, body FROM marigold_cloud.main.reviews;
INSTALL fts; LOAD fts;
PRAGMA create_fts_index('reviews', 'review_id', 'product', 'body');
SELECT review_id, product, score
FROM (SELECT *, fts_main_reviews.match_bm25(review_id, 'monstera') AS score FROM reviews)
WHERE score IS NOT NULL ORDER BY score DESC;
