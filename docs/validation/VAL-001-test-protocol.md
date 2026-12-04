# VAL-001 — Reconciliation training validation test protocol

| Field | Value |
|---|---|
| Document ID | VAL-001 |
| Revision | 0.1 |
| Status | Educational draft; not a formally approved validation protocol |
| Test environment | Local Ubuntu/WSL2, PostgreSQL 18, synthetic `*_v2` databases |
| Execution approval | Not assigned; no regulated test release |

## Objective and coverage
Test that deterministic fixtures, mapping, discrepancy logic, training proposals and rolled-back correction preview give expected outcomes. This protocol does not qualify a production system.

## Preconditions
Confirm fresh baseline loaded, project scripts present, no real data, and operator authorized for the local training environment. Record Git commit and software versions before testing.

| Test ID | Test / execution | Expected result | Evidence to retain |
|---|---|---|---|
| TC-001 | Run `tests/verify_fixtures.py` | Fixture checks pass | Terminal output |
| TC-002 | Run `sql/06_verify.sql` | 150 mappings; 137 MATCH; 13 discrepancies | SQL output |
| TC-003 | Inspect `dashboard_status_counts` | 8 VALUE_MISMATCH, 3 MISSING_EDC, 2 MISSING_LIMS | Query output |
| TC-004 | Inspect `discrepancy_cases` | 13 cases, 13 TRAINING_APPROVED; none CLOSED | Query output |
| TC-005 | Run `sql/09_preview_training_resolution.sql` | 150 preview matches; 13 temporary entries; ROLLBACK | Complete command output |
| TC-006 | Repeat baseline query after preview | 137 MATCH; 13 discrepancies unchanged | SQL output |
| TC-007 | Inspect `dashboard_correction_evidence` | 8 UPDATE and 5 INSERT proposals; NOT_COMMITTED | Query output |
| TC-008 | Filter Metabase cases by target system | EDC 11, LIMS 2 in both connected detail tables | Screenshot or notes |
| TC-009 | Filter case category | VALUE_MISMATCH 8, MISSING_EDC 3, MISSING_LIMS 2 | Screenshot or notes |
| TC-010 | Read validation comparison | Live baseline 137/150 and fixed rolled-back preview 150/150, labels retained | Screenshot |

## Execution rules
1. Use `-X -v ON_ERROR_STOP=1` for SQL script execution to fail fast.
2. Record actual output and pass/fail separately for each test. Never mark a test executed solely because an expected result is written here.
3. If any assertion fails, document the deviation, preserve outputs, and assess prerequisites before retest.
4. Never update the original snapshots to produce a passing result.
5. Strip secrets and environment identifiers from shared evidence.

## Evidence log template
| Test ID | Executed date | Actual result | Pass/Fail/Not run | Evidence path | Deviation ID |
|---|---|---|---|---|---|
| TC-001 | — | — | Not run in this protocol copy | — | — |

## Exit criteria
All executed tests have traceable outcomes; all deviations are assessed; baseline unaffected; simulated preview clearly labelled rolled back. This educational protocol cannot establish regulatory compliance.

**Related:** [VAL-002 summary](VAL-002-validation-summary.md).