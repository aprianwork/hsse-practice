DROP TABLE IF EXISTS dwh.fact_incident;

CREATE TABLE dwh.fact_incident (
    incident_id    VARCHAR(20) PRIMARY KEY,
    site_id        INT NOT NULL REFERENCES dwh.dim_site(site_id),
    incident_date  DATE,
    severity       VARCHAR(20),
    reported_by    VARCHAR(100),
    injured_count  INT
);

INSERT INTO dwh.fact_incident
    (incident_id, site_id, incident_date, severity, reported_by, injured_count)
SELECT s.incident_id,
       d.site_id,
       s.incident_date,
       s.severity,
       s.reported_by,
       s.injured_count
FROM staging.hsse_incident s
JOIN dwh.dim_site d
  ON d.site_name = COALESCE(s.site_name, 'Unknown');