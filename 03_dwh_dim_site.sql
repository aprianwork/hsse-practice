DROP TABLE IF EXISTS dwh.dim_site CASCADE;

CREATE TABLE dwh.dim_site (
    site_id   SERIAL PRIMARY KEY,
    site_name VARCHAR(100) NOT NULL UNIQUE
);

INSERT INTO dwh.dim_site (site_name)
SELECT DISTINCT site_name
FROM staging.hsse_incident
WHERE site_name IS NOT NULL
ORDER BY site_name;

INSERT INTO dwh.dim_site (site_name) VALUES ('Unknown');