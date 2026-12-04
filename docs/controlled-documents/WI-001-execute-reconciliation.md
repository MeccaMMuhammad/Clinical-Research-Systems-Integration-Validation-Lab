# WI-001 — Execute and verify baseline reconciliation

| ID | Revision | State | Audience |
|---|---|---|---|
| WI-001 | 0.1 | Educational draft; not approved | Lab operator |

## Purpose
Reproduce the 150-subject synthetic baseline without changing source values.

## Preconditions
- Ubuntu terminal in the project root; PostgreSQL running; four project databases initialized.
- Do **not** rerun `setup.sh` if the databases exist.
- `psql` is installed and the lab operator has access to local `postgres` maintenance identity.

## Procedure
1. Confirm location: `pwd`. Ensure path ends in `Clinical_Research_Systems_Lab_Expanded_With_Discrepancy_Workflow`.
2. Test fixtures:
   ```bash
   python3 tests/verify_fixtures.py
   python3 tests/verify_training_resolution.py
   ```
3. Run baseline comparison:
   ```bash
   sudo -u postgres psql -X -v ON_ERROR_STOP=1 -d reconciliation_lab_v2 -f sql/05_reconcile.sql
   ```
4. Run assertions:
   ```bash
   sudo -u postgres psql -X -v ON_ERROR_STOP=1 -d reconciliation_lab_v2 -f sql/06_verify.sql
   ```
5. Read the live dashboard summary, if reporting views exist:
   ```bash
   sudo -u postgres psql -X -d reconciliation_lab_v2 -c "SELECT * FROM public.dashboard_kpis;"
   ```
6. Capture date, script name, results and deviations in a local execution log. Do not commit passwords or real identifiers.

## Expected results
150 mapped; 137 MATCH; 8 VALUE_MISMATCH; 3 MISSING_EDC; 2 MISSING_LIMS; 0 missing clinical/date mismatches; rate 91.3%.

## Troubleshooting
- `psql: command not found`: install PostgreSQL client and confirm PATH.
- Connection failure: check `sudo service postgresql status` and local database.
- Relation missing: confirm fresh setup completed; do not reset a populated environment.
- Unexpected count: inspect deterministic fixtures and mappings; never force corrections to make tests pass.
- At a `reconciliation_lab_v2=#` prompt, enter `\q` to exit; at `(END)`, press `q` first.

## Completion criterion
Evidence supports the expected *baseline*, not clinical truth or corrected source-system records.

**Related:** [SOP-001](SOP-001-clinical-reconciliation.md), [VAL-001](../validation/VAL-001-test-protocol.md).