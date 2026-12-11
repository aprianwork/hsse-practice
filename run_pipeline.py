from pathlib import Path

import psycopg

FOLDER = Path(__file__).parent
FILES = [
    "02_staging_hsse_incident.sql",
    "03_dwh_dim_site.sql",
    "04_dwh_fact_incident.sql",
    "05_dq_summary.sql",
]

with psycopg.connect(host="localhost", port=5432, dbname="hsse_practice", user="postgres") as conn:
    with conn.cursor() as cur:
        for nama in FILES:
            cur.execute((FOLDER / nama).read_text(encoding="utf-8"))
            print(f"OK  {nama}")

        cur.execute("SELECT cek, jumlah FROM dwh.dq_summary")
        for cek, jumlah in cur.fetchall():
            print(f"{cek:35} {jumlah}")