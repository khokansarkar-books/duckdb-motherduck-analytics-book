-- Mastering DuckDB and MotherDuck, Section 17.2 prompt_jev(): calibrated answers to closed questions
-- Listing 1 of 1 in this section, as printed in the book.
-- Needs: a MotherDuck account.

-- Probability (0 to 1) that the statement holds
SELECT review_id, prompt_jev(body, 'Did the item arrive damaged?') AS p_damaged
FROM marigold_cloud.main.reviews;

-- One label from a fixed list
SELECT review_id,
       prompt_jev(body, 'What is this review mainly about?',
                  choice := ['plant health', 'packaging', 'delivery', 'seller']) AS topic
FROM marigold_cloud.main.reviews;
