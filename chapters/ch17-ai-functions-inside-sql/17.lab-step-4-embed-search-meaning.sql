-- Mastering DuckDB and MotherDuck, Section 17 Hands-on lab
-- Listing 4 of 5 in this lab, as printed in the book.
-- Needs: a MotherDuck account.

ALTER TABLE marigold_cloud.main.reviews ADD COLUMN emb FLOAT[512];
UPDATE marigold_cloud.main.reviews SET emb = embedding(body);

WITH q AS (SELECT embedding('my order was not packed well and things broke') AS v)
SELECT r.review_id, r.body, round(array_cosine_similarity(r.emb, q.v), 3) AS similarity
FROM marigold_cloud.main.reviews AS r, q
ORDER BY similarity DESC LIMIT 3;
