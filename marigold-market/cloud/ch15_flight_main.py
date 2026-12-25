"""Chapter 15 hands-on lab: Step 2. Write the Flight.

Mastering DuckDB and MotherDuck, January 2027 edition. Companion code, MIT licence.
Needs a MotherDuck account; set the motherduck_token environment variable first.
Not tested by run_all.py.
"""
import json, os, urllib.request
import duckdb

URL = os.environ.get("FX_URL", "https://api.frankfurter.dev/v1/latest?base=EUR&symbols=INR,GBP,USD")

def step(name, status, **fields):
    extra = " ".join(f"{k}={v}" for k, v in fields.items())
    print(f"@flight-run {name} {status} {extra}".strip(), flush=True)

def main():
    step("extract", "running")
    with urllib.request.urlopen(URL, timeout=30) as resp:
        data = json.load(resp)
    step("extract", "ok", rows=len(data["rates"]))

    step("transform", "running")
    rows = [(data["date"], data["base"], cur, rate) for cur, rate in data["rates"].items()]
    step("transform", "ok", rows=len(rows))

    step("load", "running")
    con = duckdb.connect("md:")
    con.execute("BEGIN")
    con.execute("DELETE FROM marigold_cloud.raw.fx_rates WHERE rate_date = ?", [data["date"]])
    con.executemany(
        "INSERT INTO marigold_cloud.raw.fx_rates (rate_date, base, currency, rate) VALUES (?, ?, ?, ?)",
        rows,
    )
    con.execute("COMMIT")
    step("load", "ok", rows=len(rows), effect="table:marigold_cloud.raw.fx_rates")

    step("verify", "running")
    n = con.execute(
        "SELECT count(*) FROM marigold_cloud.raw.fx_rates WHERE rate_date = ?", [data["date"]]
    ).fetchone()[0]
    if n != len(rows):
        step("verify", "failed", error=f"\"expected {len(rows)} rows, found {n}\"")
        raise SystemExit(1)
    step("verify", "ok", rows=n, branch="ok")

if __name__ == "__main__":
    main()
