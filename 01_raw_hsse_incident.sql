DROP TABLE IF EXISTS raw.hsse_incident CASCADE;

CREATE TABLE raw.hsse_incident (
    incident_id    TEXT,
    site_name      TEXT,
    incident_date  TEXT,
    severity       TEXT,
    reported_by    TEXT,
    injured_count  TEXT
);

INSERT INTO raw.hsse_incident VALUES
('INC-001', 'Site Jakarta',    '2026-11-01',  'Minor',    'Budi', '0'),
('INC-001', 'Site Jakarta',    '2026-11-01',  'Minor',    'Budi', '0'),
('INC-002', 'site jakarta ',   '03/11/2026',  'MAJOR',    'Siti', '2'),
('INC-003', 'Site Balikpapan', '2026-11-05',  'major',    NULL,   '1'),
('INC-004', 'Balikpapan',      '5 Nov 2026',  'Minor',    'Andi', '0'),
('INC-005', 'Site Jakarta',    'invalid',     'Minor',    'Rina', '0'),
('INC-006', NULL,              '2026-11-07',  'Critical', 'Dedi', 'abc'),
('INC-007', 'Site Balikpapan', '2026-11-08',  '',         'Eko',  '-1');