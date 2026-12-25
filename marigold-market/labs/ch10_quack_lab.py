"""Chapter 10 hands-on lab: share marigold.duckdb through a Quack server.

Mastering DuckDB and MotherDuck, January 2027 edition. Companion code, MIT licence.

The book runs this lab in three terminals. This script plays all three parts in
one Python process: `server` is terminal 1 (it owns marigold.duckdb), and
`client2` and `client3` are in-memory DuckDB sessions, like terminals 2 and 3.
Every SQL statement is the one printed in the book.

Run from the work folder after the Chapter 9 lab:  python ../labs/ch10_quack_lab.py
Needs: the quack extension (installed automatically on first use).
"""
import duckdb


def run(con, who, sql, expect_error=False):
    print(f'\n[{who}] {sql.strip()}')
    try:
        cur = con.execute(sql)
        rows = cur.fetchall() if cur.description else []
        for r in rows[:10]:
            print('   ', r)
        if expect_error:
            raise AssertionError('this statement should have failed')
        return rows
    except duckdb.Error as e:
        if not expect_error:
            raise
        print('    expected error:', str(e).splitlines()[0])
        return None


# Step 1. Start the server. In terminal 1:  duckdb marigold.duckdb
server = duckdb.connect('marigold.duckdb')
run(server, 'terminal 1', "CALL quack_serve('quack:localhost', token = 'marigold-lab');")

try:
    # Step 2. Query from a client. In terminal 2, an in-memory DuckDB:
    client2 = duckdb.connect()
    run(client2, 'terminal 2', "ATTACH 'quack:localhost' AS mg (TOKEN 'marigold-lab');")
    run(client2, 'terminal 2', "SHOW ALL TABLES;")
    run(client2, 'terminal 2', """
        SELECT country, sum(revenue) AS revenue
        FROM mg.marts.fct_daily_sales
        GROUP BY ALL
        ORDER BY revenue DESC
        LIMIT 5;""")

    # Step 3. Route the session with CONNECT.
    run(client2, 'terminal 2', "CONNECT mg;")
    run(client2, 'terminal 2', "SELECT count(*) FROM staging.orders;")
    # ERRATA: the book prints FROM mg.query('SELECT current_database()') here, which fails
    # while CONNECT-ed ("Table Function with name query does not exist"). While connected,
    # a plain query already runs on the server:
    run(client2, 'terminal 2', "SELECT current_database();   -- marigold: you are on the server")
    run(client2, 'terminal 2', "DISCONNECT;")
    run(client2, 'terminal 2', "SELECT current_database();")

    # Step 4. Write from two clients.
    run(client2, 'terminal 2', """
        CREATE TABLE mg.main.app_events (
            service VARCHAR, event VARCHAR, event_at TIMESTAMP DEFAULT now()
        );""")
    run(client2, 'terminal 2', """
        INSERT INTO mg.main.app_events (service, event)
        SELECT 'checkout', 'order_placed' FROM range(1000);""")

    client3 = duckdb.connect()
    run(client3, 'terminal 3', "ATTACH 'quack:localhost' AS mg (TOKEN 'marigold-lab');")
    run(client3, 'terminal 3', """
        INSERT INTO mg.main.app_events (service, event)
        SELECT 'search', 'query_run' FROM range(500);""")
    counts = dict(run(client3, 'terminal 3', "SELECT service, count(*) FROM mg.main.app_events GROUP BY ALL;"))
    assert counts == {'checkout': 1000, 'search': 500}, counts
    # Back in terminal 1, the server's own session sees every client's committed writes.
    run(server, 'terminal 1', "SELECT count(*) FROM app_events;   -- 1,500")

    # Step 5. Run a one-off query.
    run(client2, 'terminal 2',
        "FROM quack_query('quack:localhost', 'SELECT count(*) AS events FROM app_events', token = 'marigold-lab');")

    # Step 6. Give each client its own token (the statements from Section 10.5), in terminal 1:
    run(server, 'terminal 1', "CREATE TABLE quack_tokens (token VARCHAR PRIMARY KEY, owner VARCHAR);")
    run(server, 'terminal 1', """
        INSERT INTO quack_tokens VALUES
            ('tok-analysts-7f3a', 'analysts'),
            ('tok-pipeline-91c2', 'nightly pipeline');""")
    run(server, 'terminal 1', """
        CREATE MACRO check_token(sid, client_token, server_token) AS
            client_token IN (SELECT token FROM quack_tokens);""")
    run(server, 'terminal 1', "SET GLOBAL quack_authentication_function = 'check_token';")

    client4 = duckdb.connect()   # terminal 3, attaching again
    run(client4, 'terminal 3', "ATTACH 'quack:localhost' AS mg2 (TOKEN 'tok-analysts-7f3a');   -- works")
    run(client4, 'terminal 3', "ATTACH 'quack:localhost' AS mg3 (TOKEN 'marigold-lab');        -- Authentication failed",
        expect_error=True)
finally:
    # Step 7. Stop the server. In terminal 1:
    run(server, 'terminal 1', "CALL quack_stop('quack:localhost');")
    server.close()
print('\nChapter 10 lab finished.')
