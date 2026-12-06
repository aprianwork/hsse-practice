-- Data quality: ringkasan masalah kualitas data di staging
CREATE OR REPLACE VIEW dwh.dq_summary AS
SELECT 'baris raw' AS cek, COUNT(*) AS jumlah
FROM raw.hsse_incident
UNION ALL
SELECT 'baris staging', COUNT(*)
FROM staging.hsse_incident
UNION ALL
SELECT 'duplikat dibuang',
       (SELECT COUNT(*) FROM raw.hsse_incident)
     - (SELECT COUNT(*) FROM staging.hsse_incident)
UNION ALL
SELECT 'site_name kosong', COUNT(*)
FROM staging.hsse_incident WHERE site_name IS NULL
UNION ALL
SELECT 'incident_date kosong/tidak valid', COUNT(*)
FROM staging.hsse_incident WHERE incident_date IS NULL
UNION ALL
SELECT 'severity kosong', COUNT(*)
FROM staging.hsse_incident WHERE severity IS NULL
UNION ALL
SELECT 'injured_count kosong/tidak valid', COUNT(*)
FROM staging.hsse_incident WHERE injured_count IS NULL;