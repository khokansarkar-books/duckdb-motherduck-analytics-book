-- Mastering DuckDB and MotherDuck, Section 19.4 Secure views: row- and column-level security
-- Listing 2 of 2 in this section, as printed in the book.
-- Fragment: part of a longer listing or a pattern, not runnable on its own.

'XXXXXX' || right(phone, 4) AS phone                            -- partial mask
NULL::VARCHAR AS email                                         -- keep the column, drop values
round(lifetime_value, -2) AS lifetime_value                    -- reduce precision
CASE WHEN is_role_in_session('support') THEN phone END AS phone  -- role-based
