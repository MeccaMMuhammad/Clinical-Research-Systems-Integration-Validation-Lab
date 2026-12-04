-- Assumes clean package-created databases with no corrections yet.
WITH compared AS (
 SELECT CASE
 WHEN c.patient_id IS NULL THEN 'MISSING_CLINICAL'
 WHEN l.sample_id IS NULL THEN 'MISSING_LIMS'
 WHEN e.subject_id IS NULL THEN 'MISSING_EDC'
 WHEN e.reported_assay IS DISTINCT FROM l.assay_result THEN 'VALUE_MISMATCH'
 WHEN c.encounter_date IS DISTINCT FROM e.visit_date OR c.encounter_date IS DISTINCT FROM l.collection_date THEN 'DATE_MISMATCH'
 ELSE 'MATCH' END AS status
 FROM subject_map m LEFT JOIN clinical_snapshot c USING(patient_id)
 LEFT JOIN edc_snapshot e USING(subject_id) LEFT JOIN lims_snapshot l USING(sample_id)
)
SELECT status, COUNT(*) AS records FROM compared GROUP BY status ORDER BY status;
DO $$
DECLARE n INT; good INT; mismatch INT; medc INT; mlims INT; mclinical INT; dates INT;
BEGIN
 SELECT COUNT(*) INTO n FROM subject_map;
 IF n<>150 THEN RAISE EXCEPTION 'Expected 150 mappings, got %',n; END IF;
 SELECT COUNT(*) FILTER (WHERE status='MATCH'), COUNT(*) FILTER (WHERE status='VALUE_MISMATCH'),
        COUNT(*) FILTER (WHERE status='MISSING_EDC'),COUNT(*) FILTER (WHERE status='MISSING_LIMS'),
        COUNT(*) FILTER (WHERE status='MISSING_CLINICAL'),COUNT(*) FILTER (WHERE status='DATE_MISMATCH')
 INTO good,mismatch,medc,mlims,mclinical,dates
 FROM (SELECT CASE
 WHEN c.patient_id IS NULL THEN 'MISSING_CLINICAL'
 WHEN l.sample_id IS NULL THEN 'MISSING_LIMS'
 WHEN e.subject_id IS NULL THEN 'MISSING_EDC'
 WHEN e.reported_assay IS DISTINCT FROM l.assay_result THEN 'VALUE_MISMATCH'
 WHEN c.encounter_date IS DISTINCT FROM e.visit_date OR c.encounter_date IS DISTINCT FROM l.collection_date THEN 'DATE_MISMATCH'
 ELSE 'MATCH' END AS status
 FROM subject_map m LEFT JOIN clinical_snapshot c USING(patient_id)
 LEFT JOIN edc_snapshot e USING(subject_id) LEFT JOIN lims_snapshot l USING(sample_id)) s;
 IF (good,mismatch,medc,mlims,mclinical,dates)<>(137,8,3,2,0,0) THEN
 RAISE EXCEPTION 'Unexpected counts match %, mismatch %, missing EDC %, missing LIMS %, missing clinical %, date issues %',good,mismatch,medc,mlims,mclinical,dates;
 END IF;
END $$;
