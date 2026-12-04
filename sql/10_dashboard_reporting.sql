-- Dashboard preparation for Metabase. Run AFTER setup.sh and baseline verification.
-- Re-runnable, read-only data view over existing source snapshots.
-- The view computes statuses dynamically. It does not modify research records.
CREATE OR REPLACE VIEW dashboard_reconciliation AS
SELECT m.patient_id, m.subject_id, m.sample_id,
       c.encounter_date AS clinical_date,
       e.visit_date AS edc_date,
       l.collection_date AS lims_date,
       e.reported_assay AS edc_value,
       l.assay_result AS lims_value,
       CASE
         WHEN c.patient_id IS NULL THEN 'MISSING_CLINICAL'
         WHEN l.sample_id IS NULL THEN 'MISSING_LIMS'
         WHEN e.subject_id IS NULL THEN 'MISSING_EDC'
         WHEN e.reported_assay IS DISTINCT FROM l.assay_result THEN 'VALUE_MISMATCH'
         WHEN c.encounter_date IS DISTINCT FROM e.visit_date
           OR c.encounter_date IS DISTINCT FROM l.collection_date THEN 'DATE_MISMATCH'
         ELSE 'MATCH'
       END AS reconciliation_status
FROM subject_map m
LEFT JOIN clinical_snapshot c ON c.patient_id = m.patient_id
LEFT JOIN edc_snapshot e ON e.subject_id = m.subject_id
LEFT JOIN lims_snapshot l ON l.sample_id = m.sample_id;

CREATE OR REPLACE VIEW dashboard_status_counts AS
SELECT reconciliation_status, COUNT(*)::integer AS record_count
FROM dashboard_reconciliation GROUP BY reconciliation_status;

CREATE OR REPLACE VIEW dashboard_kpis AS
SELECT COUNT(*)::integer AS mapped_subjects,
  COUNT(*) FILTER (WHERE reconciliation_status = 'MATCH')::integer AS matched_subjects,
  COUNT(*) FILTER (WHERE reconciliation_status <> 'MATCH')::integer AS discrepancies,
  ROUND(100.0 * COUNT(*) FILTER (WHERE reconciliation_status = 'MATCH') /
    NULLIF(COUNT(*), 0), 1) AS match_pct
FROM dashboard_reconciliation;

-- Analytics use a dedicated read-only account, NOT postgres.
-- Create in the lab ONLY; replace the example password with a strong local secret
-- and do not commit passwords to Git or publish them in screenshots.
-- CREATE ROLE metabase_reader LOGIN PASSWORD '<set-a-local-secret>';
-- GRANT CONNECT ON DATABASE reconciliation_lab_v2 TO metabase_reader;
-- GRANT USAGE ON SCHEMA public TO metabase_reader;
-- GRANT SELECT ON dashboard_reconciliation, dashboard_status_counts, dashboard_kpis TO metabase_reader;

-- To verify fixture expectations:
-- SELECT * FROM dashboard_kpis;      -- 150 | 137 | 13 | 91.3
-- SELECT * FROM dashboard_status_counts ORDER BY reconciliation_status;
