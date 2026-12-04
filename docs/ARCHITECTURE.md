# Phase 1 architecture and reconciliation rules

Four isolated PostgreSQL databases represent three fictional source systems and a fourth analytical workspace. They are not integrated commercial systems.

- **Clinical-record simulation:** 150 PAT identifiers, pseudonym-like fictional display labels, basic demographics, and 150 encounters. These are entirely synthetic; not de-identified actual records.
- **EDC simulation:** 150 study subject IDs (SUBJ) and 147 visit reports. Three subjects have no visit row by design.
- **LIMS simulation:** 148 sample IDs (SMP). Two mapped sample IDs have no source sample row by design.
- **Reconciliation workspace:** 150 mapping rows linking PAT, SUBJ, and SMP, with seeded snapshots of the source values used for matching.

### Expected outcome

137 MATCH; 8 VALUE_MISMATCH; 3 MISSING_EDC; 2 MISSING_LIMS. All 150 mapped subjects fall into exactly one status under the SQL CASE precedence (missing LIMS checked before missing EDC). Scenarios are intentionally disjoint in this fixture.

### Data lineage, scope and security

The CSVs in `data/` and the SQL `INSERT` statements are generated from the same deterministic fixture. The snapshot rows match the corresponding source rows; they are seeded for demonstration, **not extracted by a working ETL pipeline**. The reconciliation query is read-only against the snapshot tables.

Identities are joined through the explicit `subject_map`, not via names. This lab uses a fictional assay measurement and does not prescribe clinical thresholds. Patient names are obviously fictional labels. No confidential credentials or real PHI exist.

Production-grade access controls, authenticated service connections, consent, regulatory audit trails, real clinical safety decision-making, and full SDLC validation are outside Phase 1.

## Expanded workflow: three-way comparison and training resolution
The reconciliation now includes the clinical encounter date against the EDC visit date and LIMS collection date, and the presence of each mapped clinical patient. The synthetic fixture intentionally has zero clinical/date discrepancies.

The 13-case register and training-approved correction preview are implemented in the reconciliation workspace only. The original source system database tables remain unchanged. A training preview that achieves 150 matches does not demonstrate real source-system correction, regulatory audit-trail compliance, or clinical verification.
