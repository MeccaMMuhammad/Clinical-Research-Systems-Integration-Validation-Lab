# WI-002 — Investigate cases and run a training-only correction preview

| ID | Revision | State | Audience |
|---|---|---|---|
| WI-002 | 0.1 | Educational draft; not approved | Training analyst / QA reviewer |

## Purpose
Demonstrate controlled case review, temporary corrections and verification **without** modifying original source or snapshot records.

## Preconditions
Baseline verification passes. `discrepancy_cases` exists with exactly 13 cases. Only run registration once on a fresh workspace.

## Procedure
1. Inspect current decisions:
   ```bash
   sudo -u postgres psql -X -d reconciliation_lab_v2 -c "SELECT category,case_status,COUNT(*) FROM discrepancy_cases GROUP BY category,case_status ORDER BY category;"
   ```
2. Confirm each case contains an investigation note and a proposed assay. Treat proposals as fictional assumptions. Do not assert LIMS is intrinsically authoritative.
3. If this is a **new** educational environment with OPEN cases, follow `sql/08_training_decisions.sql`; otherwise do not repeat steps unnecessarily. Expect 13 fictional `TRAINING_APPROVED` rows, not CLOSED.
4. Run the dry run:
   ```bash
   sudo -u postgres psql -X -v ON_ERROR_STOP=1 -d reconciliation_lab_v2 -f sql/09_preview_training_resolution.sql
   ```
5. Inspect the output: 8 simulated UPDATE, 3 missing EDC INSERT, 2 missing LIMS INSERT; 13 temporary audit-style entries; 150 MATCH in preview.
6. Confirm script reaches `ROLLBACK`. If it errors, stop and record the exact error.
7. Re-run baseline verification with `sql/06_verify.sql`: the original 137 matches and 13 discrepancies must remain.
8. Inspect `dashboard_correction_evidence` after the reporting script is installed; every row should show `NOT_COMMITTED`.

## Safety controls
Never run preview SQL against a production database. Do not make permanent UPDATE/INSERT changes to `edc_snapshot`, `lims_snapshot` or the independent synthetic source databases. The temporary `preview_audit` is **not retained** after rollback.

## Evidence and exception handling
Record execution timestamp, SQL file version/commit ID, status counts, assertion result, rollback, and any observed deviations. If assumptions do not hold, leave the case unresolved. No real quality or regulatory approval is represented.

**Related:** [SOP-001](SOP-001-clinical-reconciliation.md) · [VAL-001](../validation/VAL-001-test-protocol.md).