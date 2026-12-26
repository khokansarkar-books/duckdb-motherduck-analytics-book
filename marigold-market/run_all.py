"""Run the Marigold Market hands-on labs in book order, on your own machine.

    python run_all.py                 # every local lab, chapters 1-12 and 20
    python run_all.py --chapter 6     # one chapter; earlier labs are re-run quietly first
    python run_all.py --quick         # skip the 50-million-row Chapter 20 lab

Everything is written to the work/ folder next to this file. Each run starts
from an empty work/ folder, because the labs build on each other exactly as in
the book. Labs that need MotherDuck (Chapters 13-19) are in
cloud/ and are run by hand; see README.md.
"""
import argparse
import os
import re
import runpy
import sys
import time

import duckdb

HERE = os.path.dirname(os.path.abspath(__file__))
LABS = os.path.join(HERE, 'labs')
WORK = os.path.join(HERE, 'work')

# Chapter -> lab file. SQL labs run on work/marigold.duckdb (Chapter 1 in memory);
# Python labs are run as scripts from the work folder.
ORDER = [
    (1, 'ch01-lab.sql'), (2, 'ch02-lab.sql'), (3, 'ch03-lab.sql'), (4, 'ch04-lab.sql'),
    (5, 'ch05-lab.sql'), (6, 'ch06-lab.sql'), (7, 'ch07-lab.sql'), (8, 'ch08_features.py'),
    (9, 'ch09-lab.sql'), (10, 'ch10_quack_lab.py'), (11, 'ch11-lab.sql'), (12, 'ch12-lab.sql'),
    (20, 'ch20-lab.sql'),
]


def statements(path):
    """Yield (statement, expect_error) pairs from a lab file.

    CLI dot commands such as .timer are skipped. A statement followed by a
    comment containing 'expect-error' on its last line is expected to fail.
    """
    text = open(path, encoding='utf-8').read()
    kept = []
    for line in text.split('\n'):
        if line.lstrip().startswith('.'):
            kept.append('')
        else:
            kept.append(line)
    text = '\n'.join(kept)
    # A statement is expected to fail when the source line that ends it carries
    # an 'expect-error' comment. The line is found in the source, walking
    # forward, because DuckDB versions differ in which statement a trailing
    # comment is attached to.
    code_lines = [l.split('--')[0].strip() for l in kept]
    cursor = 0
    for st in duckdb.extract_statements(text):
        q = st.query
        code = [l.split('--')[0].strip() for l in q.split('\n')]
        code = [c for c in code if c]
        last = code[-1].rstrip(';').strip() if code else ''
        expect = False
        for i in range(cursor, len(kept)):
            if last and code_lines[i].rstrip(';').strip() == last:
                expect = bool(re.search(r'--[^\n]*expect-error', kept[i]))
                cursor = i + 1
                break
        yield q, expect


def show(rel_rows, cols, limit=10):
    if not cols:
        return
    widths = [max(len(str(c)), *(len(str(r[i])) for r in rel_rows[:limit])) if rel_rows else len(str(c))
              for i, c in enumerate(cols)]
    widths = [min(w, 40) for w in widths]
    fmt = '  '.join('{:<%d}' % w for w in widths)
    print('   ' + fmt.format(*[str(c)[:40] for c in cols]))
    for r in rel_rows[:limit]:
        print('   ' + fmt.format(*[str(v)[:40] for v in r]))
    if len(rel_rows) > limit:
        print(f'   ... {len(rel_rows)} rows')


def run_sql_lab(ch, path, results, verbose=True):
    con = duckdb.connect(':memory:' if ch == 1 else 'marigold.duckdb')
    out = []
    for q, expect in statements(path):
        first = ' '.join(l.strip() for l in q.split('\n') if l.strip() and not l.strip().startswith('--'))
        if verbose:
            print(f'\n-- ch{ch}> {first[:110]}')
        try:
            cur = con.execute(q)
            if cur.description:
                cols = [d[0] for d in cur.description]
                rows = cur.fetchall()
            else:
                rows, cols = [], []
            if expect:
                raise AssertionError(f'Chapter {ch}: this statement should have failed:\n{q}')
            if verbose:
                if cols == ['explain_key', 'explain_value']:
                    for r in rows:
                        print('   ' + str(r[1]).replace('\n', '\n   '))
                else:
                    show(rows, cols)
            out.append((q, cols, rows))
        except AssertionError:
            raise
        except duckdb.Error as e:
            if not expect:
                con.close()
                raise RuntimeError(f'Chapter {ch} failed on:\n{q}\n\n{e}') from e
            if verbose:
                print(f'   expected error: {str(e).splitlines()[0][:150]}')
            out.append((q, None, str(e)))
    con.close()
    results[ch] = out


def main(argv=None):
    ap = argparse.ArgumentParser()
    ap.add_argument('--chapter', type=int, action='append')
    ap.add_argument('--quick', action='store_true', help='skip the Chapter 20 lab (50 million rows)')
    ap.add_argument('--quiet', action='store_true')
    args = ap.parse_args(argv)
    import shutil
    shutil.rmtree(WORK, ignore_errors=True)
    os.makedirs(WORK)
    os.chdir(WORK)
    print(f'DuckDB {duckdb.__version__}, working in {WORK}')
    results = {}
    last = max(args.chapter) if args.chapter else None
    for ch, name in ORDER:
        quiet = args.quiet
        if args.chapter and ch not in args.chapter:
            # earlier labs build the state the chosen chapter needs
            if ch > last or ch in (10, 20):
                continue
            quiet = True
        if args.quick and ch == 20:
            continue
        path = os.path.join(LABS, name)
        if ch == 12 and tuple(int(x) for x in duckdb.__version__.split('.')[:3]) < (2, 0, 1):
            print(f'\n========== Chapter 12 skipped: COPY ... (FORMAT delta) needs DuckDB 2.0.1 or later')
            continue
        print(f'\n========== Chapter {ch}: {name} ==========')
        t = time.time()
        if name.endswith('.py'):
            runpy.run_path(path, run_name='__main__')
            results[ch] = []
        else:
            run_sql_lab(ch, path, results, verbose=not quiet)
        print(f'========== Chapter {ch} done in {time.time() - t:.1f} s')
    return results


if __name__ == '__main__':
    main()
