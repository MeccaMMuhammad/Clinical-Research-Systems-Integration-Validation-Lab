# SOP-001 — Clinical data reconciliation and discrepancy management

| Control field | Value |
|---|---|
| Document ID | SOP-001 |
| Revision | 0.1 — educational draft |
| Effective date | Not assigned; uncontrolled training example |
| Process owner | Lab operator / portfolio author |
| Reviewed/approved by | Not assigned; no real QA approval |
| Applies to | Synthetic PostgreSQL reconciliation workspace |
| Source of truth | Git history and documented project scripts |

## 1. Purpose
Define a repeatable approach to compare synthetic clinical, EDC and LIMS snapshots; identify record-level discrepancies; document proposed actions; validate *temporary* correction scenarios; and retain truthful evidence of results. This SOP must not be used on real clinical systems.

## 2. Scope and exclusions
Scope includes the four `*_v2` PostgreSQL databases, scripted training case register, temporary-copy preview, verification SQL, and Metabase read-only reporting. Excludes real patient records, production ETL, actual source changes, clinical sign-off, electronic signatures, and 21 CFR Part 11 compliance.

## 3. Responsibilities
- **Lab operator:** establish prerequisites; run scripts in order; record command outputs; protect baseline and secrets; investigate deviations.
- **Training reviewer (fictional record):** demonstrate a simulated review decision only; never assert actual independent authorization.
- **Technical document author:** keep scripts, acceptance criteria, screenshots, and document versions aligned.

## 4. Definitions
**EDC:** electronic data capture simulation. **LIMS:** laboratory information management simulation. **Baseline:** uncorrected deterministic snapshot comparison. **Discrepancy case:** documented exception. **TRAINING_APPROVED:** simulated case decision, not a release. **Preview:** changes to temporary copies within a transaction. **Rollback:** transaction reverted; no source record changes.

## 5. Preconditions
1. Confirm isolated Ubuntu/WSL2/PostgreSQL training environment; verify project location.
2. Verify no real PHI or credentials are present in project files.
3. For first installation only, run `setup.sh` after checking that four target databases do not exist. **Never rerun setup.sh on the populated lab.**
4. Run `python3 tests/verify_fixtures.py` and `python3 tests/verify_training_resolution.py`.
5. Verify baseline via `sql/05_reconcile.sql` and `sql/06_verify.sql`.

## 6. Procedure
### 6.1 Detect and classify
Execute read-only reconciliation SQL. Join patients, subjects and samples through `subject_map`, not names. Apply CASE precedence: missing clinical, missing LIMS, missing EDC, assay mismatch, date mismatch, then MATCH. Verify each mapped subject receives one status. Record counts and date of observation.

### 6.2 Register discrepancy cases
Use `sql/07_register_cases.sql` **only once** on a freshly initialized workspace. Check identifiers, category, target system, investigation note and proposed assay against fictional fixture. Do not infer that the LIMS value is independently correct.

### 6.3 Review training proposals
Review each case's classification and rationale. Only then execute `sql/08_training_decisions.sql` in the educational scenario. Expected outcome: 13 `TRAINING_APPROVED` rows. A recorded training decision is not a clinical QA authorization or source verification.

### 6.4 Preview proposed changes
Execute `sql/09_preview_training_resolution.sql`. Its transaction creates `preview_edc`, `preview_lims`, and `preview_audit` temporary tables. It demonstrates eight EDC updates, three EDC inserts, and two LIMS inserts in temporary copies. Confirm 150 matching records and exactly 13 simulated entries before `ROLLBACK`.

### 6.5 Verify unaffected baseline
Rerun read-only baseline checks. Expected: 137 MATCH and 13 discrepancies remain. Never label rolled-back corrections as committed or cases as CLOSED.

### 6.6 Report results
Run baseline reporting SQL `sql/10_dashboard_reporting.sql`, `sql/11_dashboard_verify.sql`, and additional views `sql/12_additional_reporting_views.sql` after the reporting role exists. Metabase uses `metabase_reader`. Distinguish dynamic baseline measurements from fixed historical preview figures.

## 7. Deviations and escalation
If a count, expected schema, permission or transaction result differs, stop; capture exact output; do not adjust source data to force a pass. Review script prerequisites, mapping, missing records, and execution order. Do not rerun non-idempotent case insertion without evaluating existing records.

## 8. Acceptance and evidence
Required training checks: 150 mappings; 137/8/3/2 baseline; 13 registered cases; 13 fictional training decisions; 13 preview entries; 150 preview MATCH; rollback; original baseline unchanged. Capture console output and screenshots without credentials.

## 9. Record control and change history
Store source Markdown in Git, link execution evidence separately, and update revision on substantive changes. Repository commit history is versioning, **not** a regulated QMS audit trail or electronic signature.

| Revision | Date | Summary |
|---|---|---|
| 0.1 | 2026-12-04 | Initial educational SOP aligned to completed lab |

## 10. References
[Architecture](../ARCHITECTURE.md) · [WI-001](WI-001-execute-reconciliation.md) · [WI-002](WI-002-discrepancy-preview.md) · [VAL-001](../validation/VAL-001-test-protocol.md) · [Standards register](../reference/standards-applicability.md).