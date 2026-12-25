# Mastering DuckDB and MotherDuck, Section 15.3 Watching runs and the Flight Explainer
# Listing 2 of 2 in this section, as printed in the book.
# Needs: a MotherDuck account.

print("@flight-run load running", flush=True)
# ... write the rows ...
print(f"@flight-run load ok rows={n} effect=table:marigold_cloud.raw.fx_rates", flush=True)
