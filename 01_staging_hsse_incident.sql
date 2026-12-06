DROP TABLE IF EXISTS staging.hsse_incident CASCADE;

-- Staging: cleansing data HSSE dari raw
CREATE TABLE staging.hsse_incident AS
WITH dedup AS (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY incident_id ORDER BY incident_id) AS rn
    FROM raw.hsse_incident
)
SELECT
    incident_id,
    CASE
        WHEN LOWER(site_name) LIKE '%jakarta%'    THEN 'Site Jakarta'
        WHEN LOWER(site_name) LIKE '%balikpapan%' THEN 'Site Balikpapan'
    END AS site_name,
    CASE
        WHEN incident_date ~ '^\d{4}-\d{2}-\d{2}$'         THEN TO_DATE(incident_date, 'YYYY-MM-DD')
        WHEN incident_date ~ '^\d{2}/\d{2}/\d{4}$'         THEN TO_DATE(incident_date, 'DD/MM/YYYY')
        WHEN incident_date ~ '^\d{1,2} [A-Za-z]{3} \d{4}$' THEN TO_DATE(incident_date, 'DD Mon YYYY')
    END AS incident_date,
    NULLIF(INITCAP(TRIM(severity)), '') AS severity,
    reported_by,
    CASE WHEN injured_count ~ '^\d+$' THEN injured_count::INT END AS injured_count
FROM dedup
WHERE rn = 1;