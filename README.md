# HSSE Data Pipeline Practice

Project latihan data engineering: membersihkan data insiden HSSE (Health, Safety, Security, Environment) yang berantakan, lalu memodelkannya menjadi data mart untuk dashboard Power BI.

## Alur data

raw -> staging -> dwh -> Power BI

- **raw**: data mentah apa adanya (semua kolom TEXT, sengaja berisi duplikat, format tanggal campur, nilai kosong dan tidak valid)
- **staging**: hasil cleansing (hapus duplikat, standarisasi nama site, konversi tanggal dan angka)
- **dwh**: data mart dengan `dim_site` dan `fact_incident` (dihubungkan foreign key)

## Tech stack

PostgreSQL, DBeaver, Power BI, Git

## Isi repo

| File | Fungsi |
|---|---|
| `01_staging_hsse_incident.sql` | Cleansing raw ke staging (CTE dan window function) |
| `02_dq_summary.sql` | View ringkasan kualitas data |

## Contoh masalah data yang dibersihkan

- Duplikat `incident_id`
- Nama site tidak konsisten (`Site Jakarta`, `site jakarta `, `Balikpapan`)
- Tiga format tanggal berbeda
- `injured_count` tidak valid (`abc`, `-1`)
- Nilai kosong pada site, severity, dan reported_by