# Why reconciliation previews roll back

## Problem
A data quality discrepancy establishes that two records disagree or that a mapped row is absent. It does **not** establish which record is correct. Automatically using one system's value as truth may introduce a new error.

## Training design
The lab separates three states:
1. **Baseline observation:** 137 of 150 mapped subjects match. These counts are dynamically calculated from seeded snapshots.
2. **Proposed action:** 13 case records identify possible changes and fictional training decisions. The correction evidence view labels all as `NOT_COMMITTED`.
3. **Preview validation:** updates and inserts affect temporary copies only, yielding 150 matches and 13 temporary audit-style entries. `ROLLBACK` discards them.

This structure tests technical feasibility without pretending that clinical authorization or actual source remediation occurred.

## Why baseline and preview share a dashboard
The comparison view displays a dynamic baseline next to a **fixed historical preview result** labelled `PREVIOUSLY_VALIDATED_ROLLED_BACK`. It is not a live after-correction measurement.

## Data provenance
The lab's source datasets and snapshots come from deterministic fiction. They are not authenticated extracts, a working source ETL, or actual patient care data. The join uses explicit patient/subject/sample mapping instead of matching display names.

## Control boundaries
- SQL validation and rollback demonstrate selected test assertions in a controlled simulation.
- Git commits document authored code, not regulated audit trail or electronic-signature controls.
- Metabase SELECT access demonstrates reporting role configuration, not complete role-based qualification.
- Clinical data protection, real review authorization, event logging, retention, and production GxP/Part 11 controls are not implemented.

For governed processing, an organization would need approved sources, independent review, access and signature controls where applicable, traceability, validated lifecycle evidence, and durable authorized change records.

**Related:** [SOP-001](../controlled-documents/SOP-001-clinical-reconciliation.md), [Standards applicability](../reference/standards-applicability.md).