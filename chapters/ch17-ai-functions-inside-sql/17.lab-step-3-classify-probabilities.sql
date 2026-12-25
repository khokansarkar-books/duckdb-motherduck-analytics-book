-- Mastering DuckDB and MotherDuck, Section 17 Hands-on lab
-- Listing 3 of 5 in this lab, as printed in the book.
-- Needs: a MotherDuck account.

SELECT review_id,
       round(prompt_jev(body, 'Does the customer report a problem with the seller?'), 2) AS p_seller_issue,
       prompt_jev(body, 'How satisfied is the customer?',
                  score := ['very unhappy', 'unhappy', 'neutral', 'happy', 'very happy']).score AS satisfaction
FROM marigold_cloud.main.reviews
ORDER BY p_seller_issue DESC;
