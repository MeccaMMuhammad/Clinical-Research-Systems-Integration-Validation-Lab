# Discrepancy management & resolution — educational work instruction

## Scope and ethics
All records, accounts, reviewers, investigation notes and approval examples are **entirely fictional**. These are not patient records. Training decisions are not legitimate clinical/QA approvals. Do not use the generated values to make real medical decisions or automatically declare one source authoritative.

## The sequence
1. **Establish the baseline** by running `sql/05_reconcile.sql` and `sql/06_verify.sql`. Confirm 137 MATCH / 8 VALUE_MISMATCH / 3 MISSING_EDC / 2 MISSING_LIMS, and no clinical or date mismatches.
2. **Identify all 13 exceptions**, assigning a unique case to every discrepant subject. See `data/discrepancy_training_cases.csv`.
3. **Investigate** by comparing EDC, LIMS, the clinical encounter, mapping keys, original fictional source values, and any simulated documents. Never assume matching values mean truth, or that LIMS always wins.
4. **Record a proposed action** with supporting evidence, potential root cause, category, target source, before/after value, and a documented rationale. The example cases contain *training proposals*, not independently established root causes.
5. **Obtain fictional training authorization** using `sql/08_training_decisions.sql` after reviewing the case registry. Do not represent this as real approval or a regulated signature.
6. **Preview** corrections against **temporary PostgreSQL copies**, with an audit-style before/after log, using `sql/09_preview_training_resolution.sql`. Do not update the authoritative synthetic EDC/LIMS databases or original CSV files.
7. **Rerun the reconciliation in preview**: all 150 should match in the hypothetical corrected scenario. Because changes are rolled back, the baseline original stays at 137/8/3/2.
8. **Document verification and closure criteria**. Cases would only be closed following justified, authorized source-system correction and evidence of successful re-reconciliation; the current packet does **not** mark cases CLOSED.

## Decision matrix
| Status | Possible investigation | Training preview action | What cannot be assumed |
|---|---|---|---|
| VALUE_MISMATCH (8) | Compare clinical context, mapping, source evidence | Preview updating EDC copies to the LIMS value | LIMS is universally correct |
| MISSING_EDC (3) | Look for omitted EDC visit and its source evidence | Preview inserting missing EDC visit rows | Every missing visit should be fabricated |
| MISSING_LIMS (2) | Check sample receipt/accession evidence | Preview inserting missing LIMS sample rows | Specimen was actually collected |

The proposed repairs are *illustrative assumptions of fictional case resolutions*. Real systems require review of originating evidence and controlled corrections, and some discrepancies should remain open.

## Traceability and data lineage
- `clinical_lab_v2`, `edc_lab_v2`, `lims_lab_v2` = three distinct **source simulations**.
- `reconciliation_lab_v2` = static snapshots and work-in-progress discrepancy register.
- `sql/09_preview_training_resolution.sql` changes only temporary copies inside a transaction; it records simulated audit evidence and rolls back.
- **Not yet implemented:** independent actual approval controls, an authenticated access model, controlled changes in source databases, automated snapshot-refresh pipeline, durable source-system audit trails, revalidation-based real case closure.

## Upcoming phases
Controlled source corrections, separate QA approval roles, permission denial tests and Linux/PostgreSQL onboarding/offboarding, followed by a full technical documentation suite (Diátaxis).
