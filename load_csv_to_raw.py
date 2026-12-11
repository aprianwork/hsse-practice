import csv
from pathlib import Path

import psycopg

CSV_PATH = Path(__file__).parent / "hsse_incident_extra.csv"
KOLOM = ["incident_id", "site_name", "incident_date", "severity", "reported_by", "injured_count"]

with open(CSV_PATH, newline="", encoding="utf-8") as f:
    rows = [tuple(r[k] or None for k in KOLOM) for r in csv.DictReader(f)]

with psycopg.connect(host="localhost", port=5432, dbname="hsse_practice", user="postgres") as conn:
    with conn.cursor() as cur:
        
        cur.execute("DELETE FROM raw.hsse_incident WHERE incident_id = ANY(%s)", ([r[0] for r in rows],))
        cur.executemany(
            "INSERT INTO raw.hsse_incident (incident_id, site_name, incident_date, severity, reported_by, injured_count) "
            "VALUES (%s, %s, %s, %s, %s, %s)",
            rows,
        )
        cur.execute("SELECT COUNT(*) FROM raw.hsse_incident")
        total = cur.fetchone()[0]

print(f"{len(rows)} baris dimuat dari CSV. Total baris di raw.hsse_incident: {total}")