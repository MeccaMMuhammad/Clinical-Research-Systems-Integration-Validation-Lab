# Reconciliation data dictionary and SQL reference

**Version:** 0.1. **Scope:** PostgreSQL 18 synthetic training environment. Confirm schemas using `\d public.table_name` before extending the fixture.

## Database inventory
| Database | Role |
|---|---|
| `clinical_lab_v2` | Fictional patient and encounter simulation |
| `edc_lab_v2` | Synthetic study subjects and EDC visit reports |
| `lims_lab_v2` | Synthetic sample records |
| `reconciliation_lab_v2` | Seeded snapshots, mapping, cases and reporting |

## Reconciliation tables
| Table | Key columns | Purpose |
|---|---|---|
| `subject_map` | `patient_id`, `subject_id`, `sample_id` (TEXT) | One-to-one cross-system mapping |
| `clinical_snapshot` | `patient_id` (TEXT), `encounter_date` (DATE) | Clinical date snapshot |
| `edc_snapshot` | `subject_id` (TEXT), `reported_assay` (NUMERIC(8,2)), `visit_date` (DATE) | EDC visit snapshot |
| `lims_snapshot` | `sample_id` (TEXT), `assay_result` (NUMERIC(8,2)), `collection_date` (DATE) | Laboratory snapshot |
| `discrepancy_cases` | `case_id` (TEXT PK), `patient_id`, `subject_id`, `sample_id`, `category`, `target_system`, `proposed_assay`, `reference_date`, `investigation_note`, `case_status`, `training_reviewer`, `training_decision_note` | Thirteen simulated investigations |

## Status values
| Value | Condition |
|---|---|
| MATCH | Presence, assay and date comparisons agree |
| VALUE_MISMATCH | EDC and LIMS values differ |
| MISSING_EDC | Mapped visit absent |
| MISSING_LIMS | Mapped laboratory sample absent |
| MISSING_CLINICAL | Clinical patient snapshot absent |
| DATE_MISMATCH | Encounter, visit or collection dates differ |
| TRAINING_APPROVED | Fictional review decision, not actual source verification |
| NOT_COMMITTED | Proposed correction not written to baseline data |

**CASE order matters:** check missing clinical, LIMS and EDC before comparing present values. In this fixture, exception categories are intentionally disjoint.

## Reporting views
| View | Contents |
|---|---|
| `dashboard_reconciliation` | Subject-level IDs, assay values, dates and reconciliation_status |
| `dashboard_status_counts` | Counts by reconciliation_status |
| `dashboard_kpis` | mapped_subjects, matched_subjects, discrepancies, match_pct |
| `dashboard_discrepancy_cases` | Case register fields for Metabase |
| `dashboard_correction_evidence` | Proposed operation, original/proposed assay, case metadata, NOT_COMMITTED |
| `dashboard_validation_comparison` | Dynamic original baseline plus fixed historical rolled-back preview values |

## Expected fixture counts
150 mapped subjects; 137 MATCH; 8 VALUE_MISMATCH; 3 MISSING_EDC; 2 MISSING_LIMS; 91.3% baseline match. Temporary preview: 150 MATCH and 13 audit-style entries, rolled back.

## Reproducibility
The independent source databases and reconciliation snapshots are populated from deterministic fixture files, **not** by an implemented live ETL pipeline. Run `sql/10_dashboard_reporting.sql` before `sql/12_additional_reporting_views.sql`. The latter requires `metabase_reader` to exist.