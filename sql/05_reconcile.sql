-- Phase 1: three-system read-only reconciliation over seeded snapshots.
-- Simulated clinical encounter dates are compared to available EDC / LIMS dates.
-- Source databases are distinct; these snapshots are static fixture replicas, not a live ETL.
WITH compared AS (
 SELECT m.patient_id, m.subject_id, m.sample_id,
        c.encounter_date AS clinical_date,
        e.visit_date AS edc_date, l.collection_date AS lims_date,
        e.reported_assay AS edc_value, l.assay_result AS lims_value,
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
 LEFT JOIN clinical_snapshot c ON c.patient_id=m.patient_id
 LEFT JOIN edc_snapshot e ON e.subject_id=m.subject_id
 LEFT JOIN lims_snapshot l ON l.sample_id=m.sample_id
)
SELECT * FROM compared ORDER BY subject_id;
