# Clinical Research Systems Integration & Data Quality Validation Lab

## Project Overview

A hands-on clinical research systems simulation demonstrating
SQL reconciliation, data quality investigation, discrepancy
management, controlled correction testing, and interactive
business intelligence reporting.

Built using entirely fictional synthetic data.

This project is a training environment, not a production
clinical system or validated GxP implementation.

## Technical Documentation Portfolio

This repository includes a **[PDF Technical Documentation Portfolio](docs/pdf/README.md)** with 11 downloadable, formatted PDF samples and an **[editable Markdown documentation library](docs/README.md)**. The materials demonstrate technical writing alongside the operational SQL and dashboard work.

| Documentation collection | Open documents | What it demonstrates |
|---|---|---|
| **PDF portfolio** | [Browse all 11 PDFs](docs/pdf/README.md) | Recruiter-ready technical writing samples |
| **Standard operating procedure** | [SOP-001: Clinical Data Reconciliation](docs/pdf/SOP-001-clinical-reconciliation.pdf) | Process governance, scope, responsibilities, exceptions and evidence |
| **Work instructions** | [WI-001: Execute Reconciliation](docs/pdf/WI-001-execute-reconciliation.pdf) · [WI-002: Investigate and Preview](docs/pdf/WI-002-discrepancy-preview.pdf) | Reproducible SQL procedures and training-only correction controls |
| **Validation documents** | [VAL-001: Test Protocol](docs/pdf/VAL-001-test-protocol.pdf) · [VAL-002: Validation Summary](docs/pdf/VAL-002-validation-summary.pdf) | Acceptance criteria, evidence expectations and observed simulation results |
| **Diátaxis documentation** | [Tutorial](docs/tutorials/first-reconciliation.md) · [How-to](docs/how-to/investigate-discrepancy.md) · [Reference](docs/reference/data-dictionary.md) · [Explanation](docs/explanation/validation-boundaries.md) | Reader-centred learning, task guidance, factual lookup and design rationale |
| **Standards and conventions** | [Applicability register](docs/reference/standards-applicability.md) · [Authoring conventions](docs/reference/documentation-conventions.md) | Canonical-style documentation, Diátaxis, quality and regulatory context |

The PDFs are portfolio deliverables; Markdown files are the editable documentation sources. All procedures, reviewer decisions and validation outputs relate to a **fictional training lab**. They are **not** approved GxP procedures, regulated validation records, or evidence of ISO certification.

## Technology Stack

- Ubuntu 26.04.1 / WSL2
- PostgreSQL 18.6
- SQL
- Python 3
- Docker
- Metabase Open Source
- Bash
- Git and GitHub (version control and published documentation)

## Project Architecture

Four PostgreSQL databases represent three fictional clinical
systems and one analytical reconciliation workspace.

| Database | Purpose |
|---|---|
| clinical_lab_v2 | Simulated clinical records and encounters |
| edc_lab_v2 | Simulated electronic data capture system |
| lims_lab_v2 | Simulated laboratory information management system |
| reconciliation_lab_v2 | Identifier mapping, source snapshots, case management, validation, and reporting |

The reconciliation workspace uses deterministic synthetic
snapshots rather than a live ETL or replication pipeline.

Patient, subject, and sample records are linked through
explicit identifier mappings.

## Dataset Overview

- 150 fictional clinical patients and encounters
- 150 mapped study subjects
- 147 EDC visit records
- 148 LIMS sample records
- 150 cross-system identifier mappings

All data is synthetic and contains no actual patient
information or protected health information.

## Baseline Data Quality Results

| Reconciliation Status | Records |
|---|---:|
| MATCH | 137 |
| VALUE_MISMATCH | 8 |
| MISSING_EDC | 3 |
| MISSING_LIMS | 2 |
| MISSING_CLINICAL | 0 |
| DATE_MISMATCH | 0 |
| Total | 150 |

Baseline match rate: **91.3%**

The reconciliation logic compares record presence,
assay values, and encounter/visit/collection dates.

## Discrepancy Investigation Workflow

Thirteen simulated discrepancy cases were registered
for investigation.

The workflow includes:

1. SQL-based discrepancy detection
2. Case registration and classification
3. Review of simulated source values and record presence
4. Investigation notes and proposed corrections
5. Fictional training reviewer decisions
6. Temporary correction simulation
7. Re-reconciliation and validation
8. Transaction rollback

All 13 cases have the status TRAINING_APPROVED.

These are fictional training decisions, not genuine clinical
or regulatory approvals. The cases have not been closed.

## Simulated Correction Operations

The training simulation proposed:

| Operation | Count |
|---|---:|
| UPDATE existing EDC values | 8 |
| INSERT missing EDC records | 3 |
| INSERT missing LIMS records | 2 |
| Total | 13 |

Changes were applied only to temporary copies of the
reconciliation snapshots.

The correction-preview transaction ended with ROLLBACK.

The original source records and baseline snapshots remain
unchanged.

## Validation Results

| Metric | Original Baseline | Temporary Preview |
|---|---:|---:|
| Total Subjects | 150 | 150 |
| Matched Subjects | 137 | 150 |
| Discrepancies | 13 | 0 |
| Match Rate | 91.3% | 100.0% |

The temporary correction preview demonstrated that the
simulated changes could reconcile all 150 records.

The 100% preview result is historical training evidence,
not a live measurement of permanently corrected data.

## Metabase Dashboard

Dashboard:
**Clinical Research Data Quality & Reconciliation**

Metabase is running locally through Docker and connects to
PostgreSQL using a dedicated read-only reporting account.

### Data Quality Overview

Four KPI cards:

- Total Clinical Subjects: 150
- Matched Subjects: 137
- Identified Discrepancies: 13
- Baseline Match Rate: 91.3%

### Discrepancy Analysis

- Bar chart showing discrepancy counts by category
- Pie chart showing the distribution of 13 discrepancies

### Detailed Investigation Reports

- Subject-Level Reconciliation Detail
- Discrepancy Case Management Detail
- Simulated Correction Evidence Detail

### Validation Reports

- Baseline vs. Correction Preview Validation
- Baseline vs. Correction Preview — Matched Subjects

### Interactive Filters

- Reconciliation Status
- Case Category
- Target System

The Case Category and Target System filters synchronize
the case-management and correction-evidence tables.

Verified filter results include:

- EDC: 11 cases
- LIMS: 2 cases
- VALUE_MISMATCH: 8 cases
- MISSING_EDC: 3 cases
- MISSING_LIMS: 2 cases

The validation comparison reports remain independent
of dashboard filters.

## PostgreSQL Reporting Views

Baseline reporting views:

- dashboard_reconciliation
- dashboard_status_counts
- dashboard_kpis

Additional reporting views:

- dashboard_discrepancy_cases
- dashboard_correction_evidence
- dashboard_validation_comparison

The correction-evidence view reports proposed changes
and NOT_COMMITTED status.

It is not a persistent historical audit trail.

## Repository Structure

```text
.
├── README.md
├── setup.sh
├── data/
├── docs/
│   ├── README.md                 # Technical documentation entry point
│   ├── ARCHITECTURE.md
│   ├── DISCREPANCY_MANAGEMENT_WORK_INSTRUCTION.md
│   ├── METABASE_DASHBOARD_PLAN.md
│   ├── controlled-documents/    # SOP-001, WI-001, WI-002
│   ├── tutorials/               # Diátaxis: learn
│   ├── how-to/                  # Diátaxis: complete tasks
│   ├── reference/               # Diátaxis: look up facts
│   ├── explanation/             # Diátaxis: understand decisions
│   ├── validation/              # VAL-001, VAL-002
│   ├── pdf/                     # 11 PDF portfolio samples + index
│   └── screenshots/             # Four Metabase evidence images
├── sql/
│   ├── 01_clinical.sql
│   ├── 02_edc.sql
│   ├── 03_lims.sql
│   ├── 04_reconciliation.sql
│   ├── 05_reconcile.sql
│   ├── 06_verify.sql
│   ├── 07_register_cases.sql
│   ├── 08_training_decisions.sql
│   ├── 09_preview_training_resolution.sql
│   ├── 10_dashboard_reporting.sql
│   ├── 11_dashboard_verify.sql
│   └── 12_additional_reporting_views.sql
└── tests/
    ├── verify_fixtures.py
    └── verify_training_resolution.py

```

## Setup and Reproduction

### Prerequisites

- Ubuntu or compatible Linux environment
- PostgreSQL
- Python 3
- Bash and sudo access

Docker and Metabase are required for dashboard visualization.

### 1. Run synthetic dataset tests

```bash
python3 tests/verify_fixtures.py
python3 tests/verify_training_resolution.py
```

### 2. Initialize PostgreSQL databases

On a fresh installation only:

```bash
bash setup.sh
```

IMPORTANT: setup.sh stops if any of the four project databases
already exists. Do not rerun it on your working environment.

### 3. Verify baseline reconciliation

```bash
sudo -u postgres psql -X -v ON_ERROR_STOP=1 \
  -d reconciliation_lab_v2 -f sql/05_reconcile.sql

sudo -u postgres psql -X -v ON_ERROR_STOP=1 \
  -d reconciliation_lab_v2 -f sql/06_verify.sql
```

### 4. Register discrepancy cases

Run once on a freshly initialized workspace:

```bash
sudo -u postgres psql -X -v ON_ERROR_STOP=1 \
  -d reconciliation_lab_v2 -f sql/07_register_cases.sql
```

### 5. Record fictional training decisions

```bash
sudo -u postgres psql -X -v ON_ERROR_STOP=1 \
  -d reconciliation_lab_v2 -f sql/08_training_decisions.sql
```

### 6. Execute the temporary correction preview

```bash
sudo -u postgres psql -X -v ON_ERROR_STOP=1 \
  -d reconciliation_lab_v2 -f sql/09_preview_training_resolution.sql
```

This simulation verifies 150 matches and 13 audit-preview
entries, then rolls back the temporary changes.

### 7. Create baseline reporting views

```bash
sudo -u postgres psql -X -v ON_ERROR_STOP=1 \
  -d reconciliation_lab_v2 -f sql/10_dashboard_reporting.sql

sudo -u postgres psql -X -v ON_ERROR_STOP=1 \
  -d reconciliation_lab_v2 -f sql/11_dashboard_verify.sql
```

### 8. Configure the reporting account

Provision a dedicated PostgreSQL role named metabase_reader
with appropriate database connection, schema usage, and
SELECT permissions.

Use a strong local password. Never publish credentials.

### 9. Create additional reporting views

After provisioning metabase_reader:

```bash
sudo -u postgres psql -X -v ON_ERROR_STOP=1 \
  -d reconciliation_lab_v2 -f sql/12_additional_reporting_views.sql
```

### 10. Configure Metabase

Run Metabase locally through Docker and connect it to
reconciliation_lab_v2 using the read-only reporting role.

Create the dashboard and saved questions described in
docs/METABASE_DASHBOARD_PLAN.md.

The SQL scripts do not automatically recreate the
Metabase dashboard or saved visualizations.

## Supporting Documentation

- [Documentation home](docs/README.md) — Controlled documents and Diátaxis navigation
- [PDF technical documentation portfolio](docs/pdf/README.md) — 11 formatted, link-checked PDF samples
- [Architecture](docs/ARCHITECTURE.md) — Database architecture and data lineage
- [Discrepancy management](docs/DISCREPANCY_MANAGEMENT_WORK_INSTRUCTION.md) — Investigation workflow
- [Metabase dashboard documentation](docs/METABASE_DASHBOARD_PLAN.md) — Implemented dashboard and reporting details

## Technical Skills Demonstrated

- PostgreSQL database development and administration
- SQL joins, CASE expressions, aggregations, and reporting views
- Cross-system data reconciliation and exception identification
- Clinical research data quality and discrepancy management concepts
- Investigation documentation and proposed correction tracking
- Simulated QA review and controlled correction workflows
- Transaction-based testing and rollback verification
- Data integrity and validation evidence reporting
- Metabase KPI development and interactive dashboard design
- Docker-based application deployment
- Python dataset consistency testing
- Bash scripting and Linux command-line operations
- SOP and work instruction authoring, document-control concepts, and Diátaxis information architecture
- Validation test protocols, retrospective summaries, and PDF technical documentation
- Technical documentation and reproducible SQL workflows

## Project Limitations

This project is an educational simulation and does not include:

- Real patient data or protected health information
- Live EDC, LIMS, or clinical system integrations
- Automated ETL or source-data synchronization
- Permanent source-system remediation
- Independently verified clinical correction approvals
- Persistent, regulated audit histories
- Complete access-control and permission-denial testing
- Production qualification or formal GxP validation
- Automated restoration of Metabase dashboards

The 100% correction-preview result was achieved in
temporary tables and subsequently rolled back.

All original source snapshots retain their baseline values.

## Future Development

- Expand structured SQL test execution evidence and traceable validation logs
- Expand identity and access management testing
- Implement additional PostgreSQL role-based access controls
- Develop persistent simulated audit-event records
- Introduce automated source snapshot refresh workflows
- Expand automated integration and regression testing
- Improve Docker and Metabase deployment reproducibility

## Disclaimer

All data, subjects, assay measurements, cases, and training
reviewers are fictional.

This laboratory is intended for technical learning and
portfolio demonstration only. It must not be used for
clinical decision-making or represented as a validated
regulated production environment.

## Dashboard Screenshots

The following screenshots were captured from the working
Metabase dashboard using entirely synthetic clinical data.

### 1. Data Quality Overview

![Clinical Research Data Quality Dashboard](docs/screenshots/01_dashboard_overview.png)

Displays the baseline KPI cards, discrepancy breakdown,
and discrepancy distribution.

### 2. Discrepancy Investigation

![Discrepancy Investigation Reports](docs/screenshots/02_discrepancy_investigation.png)

Shows subject-level reconciliation, discrepancy case management,
and proposed correction evidence.

### 3. Baseline vs. Correction Preview

![Baseline vs Correction Preview](docs/screenshots/03_validation_comparison.png)

Compares 137 original matches with 150 matches during the
temporary correction preview.

### 4. Validation Evidence Detail

![Validation Evidence Detail](docs/screenshots/04_validation_evidence_detail.png)

Documents the original and temporary-preview results,
including the PREVIOUSLY_VALIDATED_ROLLED_BACK evidence status.

The preview changes were not permanently committed.
