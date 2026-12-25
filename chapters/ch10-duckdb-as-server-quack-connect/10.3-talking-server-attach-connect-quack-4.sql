-- Mastering DuckDB and MotherDuck, Section 10.3 Talking to a server: ATTACH, CONNECT and quack_query
-- Listing 4 of 5 in this section, as printed in the book.
-- Needs: the quack extension (a DuckDB Quack server).

CREATE PERSISTENT SECRET marigold_server (
    TYPE quack,
    TOKEN 'marigold-lab',
    SCOPE 'quack:localhost'
);

ATTACH 'quack:localhost' AS mg (TYPE quack);   -- the secret supplies the token
