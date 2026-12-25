-- Mastering DuckDB and MotherDuck, Section 10.5 Securing a Quack server
-- Listing 2 of 2 in this section, as printed in the book.
-- Needs: the quack extension (a DuckDB Quack server).

CREATE TABLE quack_tokens (token VARCHAR PRIMARY KEY, owner VARCHAR);
INSERT INTO quack_tokens VALUES
    ('tok-analysts-7f3a', 'analysts'),
    ('tok-pipeline-91c2', 'nightly pipeline');

CREATE MACRO check_token(sid, client_token, server_token) AS
    client_token IN (SELECT token FROM quack_tokens);

SET GLOBAL quack_authentication_function = 'check_token';
