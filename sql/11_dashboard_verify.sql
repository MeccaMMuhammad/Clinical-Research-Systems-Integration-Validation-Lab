-- Fails if the dashboard totals do not match the expected Phase 1 fixture.
DO $$
DECLARE total integer; matches integer; issues integer;
BEGIN
 SELECT mapped_subjects, matched_subjects, discrepancies
 INTO total, matches, issues FROM dashboard_kpis;
 IF (total, matches, issues) IS DISTINCT FROM (150, 137, 13) THEN
   RAISE EXCEPTION 'Unexpected dashboard KPIs: total %, matched %, issues %', total, matches, issues;
 END IF;
 IF (SELECT COUNT(*) FROM dashboard_status_counts WHERE
   (reconciliation_status = 'MATCH' AND record_count = 137) OR
   (reconciliation_status = 'VALUE_MISMATCH' AND record_count = 8) OR
   (reconciliation_status = 'MISSING_EDC' AND record_count = 3) OR
   (reconciliation_status = 'MISSING_LIMS' AND record_count = 2)) <> 4
 THEN RAISE EXCEPTION 'Unexpected dashboard breakdown'; END IF;
 RAISE NOTICE 'Dashboard fixture verified: 150 subjects, 137 matches, 13 discrepancies';
END $$;
