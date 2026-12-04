-- Training-only dry run. Changes TEMPORARY COPIES, not original sources or snapshots.
-- Apply only previously recorded fictional training decisions.
BEGIN;
CREATE TEMP TABLE preview_edc AS TABLE edc_snapshot;
CREATE TEMP TABLE preview_lims AS TABLE lims_snapshot;
CREATE TEMP TABLE preview_audit (
 case_id TEXT, operation TEXT, source_table TEXT, record_id TEXT,
 old_assay NUMERIC(8,2), new_assay NUMERIC(8,2),
 note TEXT
) ON COMMIT DROP;
DO $$
DECLARE n INT;
BEGIN
 SELECT COUNT(*) INTO n FROM discrepancy_cases;
 IF n<>13 THEN RAISE EXCEPTION 'Expected 13 registered cases, got %',n; END IF;
 SELECT COUNT(*) INTO n FROM discrepancy_cases WHERE case_status<>'TRAINING_APPROVED' OR training_reviewer IS NULL;
 IF n<>0 THEN RAISE EXCEPTION 'All 13 cases require explicit training decisions before preview'; END IF;
END $$;
-- Record before/after values for existing EDC rows.
INSERT INTO preview_audit(case_id,operation,source_table,record_id,old_assay,new_assay,note)
SELECT d.case_id,'UPDATE','preview_edc',d.subject_id,e.reported_assay,d.proposed_assay,d.training_decision_note
FROM discrepancy_cases d JOIN preview_edc e USING(subject_id)
WHERE d.category='VALUE_MISMATCH' AND d.case_status='TRAINING_APPROVED';
UPDATE preview_edc e SET reported_assay=d.proposed_assay
FROM discrepancy_cases d WHERE e.subject_id=d.subject_id
AND d.category='VALUE_MISMATCH' AND d.case_status='TRAINING_APPROVED';
-- Missing EDC visits: synthesizing rows in a TEMPORARY preview only.
INSERT INTO preview_edc(subject_id,reported_assay,visit_date)
SELECT d.subject_id,d.proposed_assay,d.reference_date
FROM discrepancy_cases d
WHERE d.category='MISSING_EDC' AND d.case_status='TRAINING_APPROVED';
INSERT INTO preview_audit
SELECT case_id,'INSERT','preview_edc',subject_id,NULL,proposed_assay,training_decision_note
FROM discrepancy_cases WHERE category='MISSING_EDC' AND case_status='TRAINING_APPROVED';
-- Missing LIMS samples: also temporary preview-only.
INSERT INTO preview_lims(sample_id,assay_result,collection_date)
SELECT d.sample_id,d.proposed_assay,d.reference_date
FROM discrepancy_cases d
WHERE d.category='MISSING_LIMS' AND d.case_status='TRAINING_APPROVED';
INSERT INTO preview_audit
SELECT case_id,'INSERT','preview_lims',sample_id,NULL,proposed_assay,training_decision_note
FROM discrepancy_cases WHERE category='MISSING_LIMS' AND case_status='TRAINING_APPROVED';
-- Reconcile ALL THREE systems against temporary corrected copies.
WITH compared AS (
 SELECT CASE
 WHEN c.patient_id IS NULL THEN 'MISSING_CLINICAL'
 WHEN l.sample_id IS NULL THEN 'MISSING_LIMS'
 WHEN e.subject_id IS NULL THEN 'MISSING_EDC'
 WHEN e.reported_assay IS DISTINCT FROM l.assay_result THEN 'VALUE_MISMATCH'
 WHEN c.encounter_date IS DISTINCT FROM e.visit_date OR c.encounter_date IS DISTINCT FROM l.collection_date THEN 'DATE_MISMATCH'
 ELSE 'MATCH' END AS status
 FROM subject_map m
 LEFT JOIN clinical_snapshot c USING(patient_id)
 LEFT JOIN preview_edc e USING(subject_id)
 LEFT JOIN preview_lims l USING(sample_id)
)
SELECT status,COUNT(*) FROM compared GROUP BY status ORDER BY status;
DO $$
DECLARE n INT;
BEGIN
 SELECT COUNT(*) INTO n FROM (
 SELECT m.subject_id FROM subject_map m
 JOIN clinical_snapshot c USING(patient_id)
 JOIN preview_edc e USING(subject_id)
 JOIN preview_lims l USING(sample_id)
 WHERE e.reported_assay=l.assay_result AND c.encounter_date=e.visit_date AND c.encounter_date=l.collection_date
 ) verified;
 IF n<>150 THEN RAISE EXCEPTION 'Preview should reconcile 150 subjects, got %',n; END IF;
 SELECT COUNT(*) INTO n FROM preview_audit;
 IF n<>13 THEN RAISE EXCEPTION 'Expected 13 simulated audit entries, got %',n; END IF;
END $$;
SELECT * FROM preview_audit ORDER BY case_id;
ROLLBACK; -- Discard preview changes, including all temporary rows.
