"""Check that every listing in chapters/ parses.

SQL is parsed by DuckDB without running it. Listings marked as fragments, MotherDuck
SQL, dbt models or templates with <placeholders> are skipped, as their header says.
"""
import ast
import glob
import os

import duckdb
import pytest
import yaml

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
CHAPTERS = os.path.join(ROOT, 'chapters')
SKIP_MARKERS = ('Fragment:', 'MotherDuck SQL:', 'A dbt model', 'Replace the <placeholders>')


def files(ext):
    return sorted(glob.glob(os.path.join(CHAPTERS, '*', f'*.{ext}')))


def header(text):
    return '\n'.join(l for l in text.split('\n')[:8] if l.startswith(('--', '#', '//')))


@pytest.mark.parametrize('path', files('sql'), ids=os.path.basename)
def test_sql_parses(path):
    text = open(path, encoding='utf-8').read()
    if any(m in header(text) for m in SKIP_MARKERS):
        pytest.skip('not standalone DuckDB SQL (see the file header)')
    body = '\n'.join(l for l in text.split('\n') if not l.lstrip().startswith('.'))
    assert duckdb.extract_statements(body)


@pytest.mark.parametrize('path', files('py'), ids=os.path.basename)
def test_python_parses(path):
    ast.parse(open(path, encoding='utf-8').read())


@pytest.mark.parametrize('path', files('yml'), ids=os.path.basename)
def test_yaml_parses(path):
    assert yaml.safe_load(open(path, encoding='utf-8')) is not None


def test_listing_count():
    listed = [p for p in glob.glob(os.path.join(CHAPTERS, '*', '*')) if os.path.isfile(p)]
    assert len(listed) == 290
