# Tutorial — Reconcile your first synthetic clinical study

**Goal:** learn the difference between mapped subjects, EDC visits and laboratory samples by observing a controlled 150-subject reconciliation.

**You will learn:** to run read-only SQL validation, interpret discrepancies and understand what a training preview can—and cannot—demonstrate.

### Before you begin
Use an isolated Ubuntu/WSL2 environment with PostgreSQL and the project already initialized. If you are following the project for the first time, see the [root README](../../README.md) for one-time setup. **Do not rerun setup.sh if the four databases exist.**

### 1. Orient yourself
From the project root run:
```bash
pwd
ls sql/ tests/
```
Find `05_reconcile.sql` and `06_verify.sql`.

### 2. Observe the baseline
```bash
sudo -u postgres psql -X -v ON_ERROR_STOP=1 -d reconciliation_lab_v2 -f sql/05_reconcile.sql
sudo -u postgres psql -X -v ON_ERROR_STOP=1 -d reconciliation_lab_v2 -f sql/06_verify.sql
```
Expect 137 MATCH, 8 VALUE_MISMATCH, 3 MISSING_EDC and 2 MISSING_LIMS.

### 3. Learn what the categories mean
- VALUE_MISMATCH: EDC and LIMS assay values disagree.
- MISSING_EDC: no mapped EDC visit in snapshot.
- MISSING_LIMS: no mapped laboratory sample in snapshot.
Review [data definitions](../reference/data-dictionary.md).

### 4. Observe a case
```bash
sudo -u postgres psql -X -d reconciliation_lab_v2 -c "SELECT case_id,category,target_system,case_status FROM discrepancy_cases ORDER BY case_id LIMIT 5;"
```
These are fictional review records. A training-approved case is not independently verified.

### 5. Interpret dashboard results
In local Metabase, find 150 total subjects, 137 matched and 13 discrepancies. Select a discrepancy category, then clear it. The dashboard reports the preserved baseline.

### Wrap-up
You have reproduced the baseline without editing source snapshots. For task-oriented investigation, continue to the [how-to guide](../how-to/investigate-discrepancy.md).