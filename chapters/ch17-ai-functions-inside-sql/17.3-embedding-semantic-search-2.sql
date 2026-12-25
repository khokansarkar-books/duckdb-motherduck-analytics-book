-- Mastering DuckDB and MotherDuck, Section 17.3 embedding() and semantic search
-- Listing 2 of 2 in this section, as printed in the book.
-- Needs: a MotherDuck account.

WITH q AS (SELECT embedding('plants arrived with broken pots') AS v)
SELECT r.review_id, r.body, array_cosine_similarity(r.emb, q.v) AS similarity
FROM marigold_cloud.main.reviews AS r, q
ORDER BY similarity DESC
LIMIT 5;
