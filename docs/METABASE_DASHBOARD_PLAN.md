# Metabase Dashboard — Implemented Clinical Data Quality Reporting

## Project Status

IMPLEMENTED — Local training environment.

This dashboard uses entirely fictional synthetic clinical research data.
It is not a production EDC, LIMS, or validated GxP environment.

## Technology Stack

- Ubuntu 26.04.1 under Windows Subsystem for Linux 2 (WSL2)
- PostgreSQL 18.6
- Docker
- Metabase Open Source
- SQL reporting views
- Dedicated PostgreSQL reporting role: metabase_reader

Metabase runs locally at http://127.0.0.1:3000.

## Data Architecture

Four PostgreSQL databases simulate three clinical systems and
one reconciliation workspace:

- clinical_lab_v2
- edc_lab_v2
- lims_lab_v2
- reconciliation_lab_v2

The reconciliation workspace contains seeded source snapshots,
identifier mappings, discrepancy cases, and reporting views.

Snapshots are populated from deterministic synthetic fixtures.
A live source-to-target ETL pipeline has not been implemented.

## Baseline Reconciliation

Total mapped subjects: 150

- MATCH: 137
- VALUE_MISMATCH: 8
- MISSING_EDC: 3
- MISSING_LIMS: 2
- MISSING_CLINICAL: 0
- DATE_MISMATCH: 0

Baseline match rate: 91.3%.

## Reporting Views

Original views (sql/10_dashboard_reporting.sql):

- dashboard_reconciliation
- dashboard_status_counts
- dashboard_kpis

Additional views (sql/12_additional_reporting_views.sql):

- dashboard_discrepancy_cases
- dashboard_correction_evidence
- dashboard_validation_comparison

The additional reporting script depends on objects created
by the original reporting script.

Run the original reporting script before the additional one.
The additional script also requires an existing metabase_reader
PostgreSQL role.

## Implemented Metabase Dashboard

Dashboard name:
Clinical Research Data Quality & Reconciliation

### Section 1: Data Quality Overview

Four KPI cards:

- Total Clinical Subjects: 150
- Matched Subjects: 137
- Identified Discrepancies: 13
- Baseline Match Rate: 91.3%

### Section 2: Discrepancy Analysis

Discrepancy Breakdown by Type:
Bar chart showing 8 VALUE_MISMATCH, 3 MISSING_EDC,
and 2 MISSING_LIMS records.

Discrepancy Distribution by Type:
Pie chart showing the distribution of the 13 discrepancies.
MATCH records are excluded from this visualization.

### Section 3: Subject-Level Investigation

Subject-Level Reconciliation Detail:
Table containing all 150 mapped subject records with
clinical, EDC, and LIMS values and reconciliation statuses.

### Section 4: Case Management

Discrepancy Case Management Detail:
Table containing 13 investigated discrepancy cases,
including categories, proposed corrections, investigation
notes, fictional reviewers, and training decisions.

All 13 cases have the status TRAINING_APPROVED.
They are not marked as closed.

### Section 5: Simulated Correction Evidence

Simulated Correction Evidence Detail:
Table containing 13 proposed corrections:

- 8 proposed UPDATE operations
- 5 proposed INSERT operations

Application status: NOT_COMMITTED.

This view derives proposed correction evidence from saved
case records and baseline data. It is not a persistent
historical audit trail.

### Section 6: Validation Comparison

Baseline vs. Correction Preview Validation:
Table comparing the live baseline with a previously
validated temporary correction simulation.

Baseline vs. Correction Preview — Matched Subjects:
Bar chart showing 137 original matches versus
150 matches during the temporary preview.

The preview demonstrated 100% matching and zero
discrepancies, but its changes were rolled back.
The preview figures are fixed historical training results,
not live corrected-source measurements.

## Interactive Dashboard Filters

Reconciliation Status:
Connected to Subject-Level Reconciliation Detail.

Case Category:
Connected to Discrepancy Case Management Detail
and Simulated Correction Evidence Detail.

Target System:
Connected to Discrepancy Case Management Detail
and Simulated Correction Evidence Detail.

Verified Target System results:

- EDC: 11 cases
- LIMS: 2 cases

Verified Case Category results:

- VALUE_MISMATCH: 8 cases
- MISSING_EDC: 3 cases
- MISSING_LIMS: 2 cases

The validation comparison table and bar chart remain
independent of these filters.

## SQL Validation

The reporting views were verified against the expected
synthetic baseline results.

The temporary correction preview verified:

- 150 matching subjects
- 0 discrepancies
- 13 simulated audit-preview entries

The transaction concluded with ROLLBACK.

The additional reporting SQL was successfully tested
inside a transaction that also ended with ROLLBACK.

## Security and Limitations

- Metabase connects through the dedicated metabase_reader role.
- SELECT permissions were granted for reporting views.
- Production-grade role authorization and permission-denial
  testing have not yet been fully implemented.
- No real patient data or clinical records are included.
- No permanent source-system corrections were performed.
- No persistent regulated audit trail has been implemented.
- Training approvals are fictional and do not represent
  clinical or regulatory authorization.
- Actual dashboard screenshots and full deployment
  reproducibility remain to be documented.

## Reporting SQL

Run the reporting scripts after the underlying databases,
snapshots, discrepancy cases, and training decisions exist.

The metabase_reader role must be provisioned before the
additional reporting script is executed.

sql/10_dashboard_reporting.sql
sql/11_dashboard_verify.sql
sql/12_additional_reporting_views.sql

These scripts create or verify PostgreSQL reporting objects.
The Metabase application, saved questions, filters, and
dashboard layout require their own setup or restoration.

## Future Development

- Persistent audit-event recording and validation evidence
- Additional PostgreSQL roles and permission-denial tests
- Source-system integration and snapshot refresh automation
- Broader automated integration and regression testing
- Dashboard screenshots and reproducible Metabase configuration
- Final GitHub publication
