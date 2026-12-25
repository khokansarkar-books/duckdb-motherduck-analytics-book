# Mastering DuckDB and MotherDuck, Section 8.4 Getting Python data in
# Listing 2 of 3 in this section, as printed in the book.

with con.appender("shipment_events") as appender:
    for event in courier_api.stream_events():
        appender.append_row(event["shipment_id"], event["status"], event["ts"])
