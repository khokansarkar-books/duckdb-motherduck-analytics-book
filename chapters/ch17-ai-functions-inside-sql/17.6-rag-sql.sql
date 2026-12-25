-- Mastering DuckDB and MotherDuck, Section 17.6 RAG in SQL
-- Listing 1 of 1 in this section, as printed in the book.
-- Needs: a MotherDuck account.

SET VARIABLE question = 'Do succulents arrive damaged, and what goes wrong?';

WITH q AS (SELECT embedding(getvariable('question')) AS v),
hits AS (
    SELECT r.review_id, r.body
    FROM marigold_cloud.main.reviews AS r, q
    ORDER BY array_cosine_similarity(r.emb, q.v) DESC
    LIMIT 4
)
SELECT prompt(
    'Answer the question using only the reviews below. Cite review ids in square brackets. '
    || 'If the reviews do not answer it, say so.' || chr(10)
    || 'Question: ' || getvariable('question') || chr(10)
    || string_agg('[' || review_id || '] ' || body, chr(10))
) AS answer
FROM hits;
