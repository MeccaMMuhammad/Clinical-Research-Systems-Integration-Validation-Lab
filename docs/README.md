# Technical documentation home

**Clinical Research Systems Integration & Data Quality Validation Lab**  
**Status:** educational portfolio documentation, draft examples (not controlled or approved for use).

This documentation set pairs a Diátaxis information architecture with separately labelled SOPs, work instructions, and validation records. All patients, records, results and reviewer decisions are fictional.

## Find information by your goal

| Reader goal | Documentation type | Entry point |
|---|---|---|
| Learn the lab from the beginning | Tutorial | [Run your first reconciliation](tutorials/first-reconciliation.md) |
| Investigate a discrepancy now | How-to | [Investigate a discrepancy](how-to/investigate-discrepancy.md) |
| Look up fields, statuses and database objects | Reference | [Reconciliation data dictionary](reference/data-dictionary.md) |
| Understand why preview changes roll back | Explanation | [Validation boundaries](explanation/validation-boundaries.md) |

## Controlled-document examples

| ID | Document | Role |
|---|---|---|
| SOP-001 | [Clinical data reconciliation and discrepancy management](controlled-documents/SOP-001-clinical-reconciliation.md) | Governance and responsibilities |
| WI-001 | [Execute and verify reconciliation](controlled-documents/WI-001-execute-reconciliation.md) | Repeatable operator steps |
| WI-002 | [Investigate cases and preview proposed corrections](controlled-documents/WI-002-discrepancy-preview.md) | Controlled training preview |
| VAL-001 | [Validation test protocol](validation/VAL-001-test-protocol.md) | Predetermined acceptance criteria |
| VAL-002 | [Validation summary report](validation/VAL-002-validation-summary.md) | Observed historic training results |

See [standards and regulatory applicability](reference/standards-applicability.md) and [documentation conventions](reference/documentation-conventions.md).

## Implemented baseline

- 150 mapped synthetic subjects; 137 MATCH, 8 VALUE_MISMATCH, 3 MISSING_EDC, 2 MISSING_LIMS; match rate 91.3%.
- 13 registered cases with fictional TRAINING_APPROVED decisions; none represent independent clinical authorization.
- Preview in temporary PostgreSQL copies: 150 MATCH and 13 audit-style *temporary* entries, followed by ROLLBACK.
- Metabase dashboard uses read-only reporting views and an application-specific reporting login; dashboards are manually assembled.
- Permanent correction, independently verified review, regulated audit trails, actual production GxP controls, and automated source extraction are **not** implemented.

The original project materials remain at [Architecture](ARCHITECTURE.md), [Discrepancy work instruction](DISCREPANCY_MANAGEMENT_WORK_INSTRUCTION.md), and [Metabase dashboard report](METABASE_DASHBOARD_PLAN.md).

**Version:** 0.1 · **Document state:** draft · **Date:** 2026-12-04 · **Owner:** Portfolio demonstration