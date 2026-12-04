# VAL-002 — Historical reconciliation validation summary

| Field | Value |
|---|---|
| Document ID | VAL-002 |
| Revision | 0.1 |
| State | Educational retrospective summary, not approved validation |
| Evidence basis | Previously observed SQL outputs and dashboard checks in the lab |

## Objective
Summarize observed baseline reconciliation and training-only preview results, without claiming production qualification or independent clinical review.

## Observed baseline
- 150 mapped subjects.
- 137 MATCH; 8 VALUE_MISMATCH; 3 MISSING_EDC; 2 MISSING_LIMS; 0 MISSING_CLINICAL; 0 DATE_MISMATCH.
- 91.3% match rate.

## Case and preview outcomes
- 13 discrepancy cases persisted with fictional `TRAINING_APPROVED` decisions.
- Preview SQL updated 8 existing EDC rows and inserted 3 missing EDC and 2 missing LIMS rows **in temporary copies**.
- Training preview reached 150 MATCH and generated 13 temporary audit-style entries.
- `ROLLBACK` discarded temporary records. The original baseline remains 137/13.
- Correction evidence reporting view displays 13 proposals with `NOT_COMMITTED`.

## Reporting observations
The local Metabase dashboard was manually constructed and reviewed: four KPI cards, discrepancy charts, 150-row subject detail, 13-row case and correction tables, and a two-row validation comparison. Target System filtering returned EDC 11 and LIMS 2; Case Category returned 8/3/2 as expected. See [dashboard documentation](../METABASE_DASHBOARD_PLAN.md) and [screenshots](../screenshots/).

## Limitations
A complete contemporaneous, per-test signed execution package, independent review record, source-system write verification, formal access-denial study, immutable audit trail, and regulated installation/operational/performance qualification were not produced. The historical preview values in `dashboard_validation_comparison` are fixed report references, not fresh validation every time the dashboard loads.

## Conclusion
The educational fixture and selected reconciliation/preview assertions behaved as expected during the recorded exercise. This is **not** a claim that any real clinical system is validated, compliant, or remediated.

## Follow-up
For new work, execute [VAL-001](VAL-001-test-protocol.md) and populate actual results and links to evidence; expand permission testing and controlled logging before extending any assurance claims.

| Revision | Date | Summary |
|---|---|---|
| 0.1 | 2026-12-04 | Initial retrospective report based on observed lab results |