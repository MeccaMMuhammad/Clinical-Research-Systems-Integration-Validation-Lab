# How to investigate a synthetic discrepancy

**Use this guide when:** a mapped subject has status VALUE_MISMATCH, MISSING_EDC or MISSING_LIMS.

## Procedure
1. In the Metabase **Clinical Research Data Quality & Reconciliation** dashboard, clear filters.
2. Choose a **Case Category**; expected counts are 8 VALUE_MISMATCH, 3 MISSING_EDC, or 2 MISSING_LIMS.
3. Review **Discrepancy Case Management Detail** and note `case_id`, `subject_id`, `sample_id`, `target_system`, `investigation_note`, and `case_status`.
4. Cross-reference the `Subject-Level Reconciliation Detail` table for baseline assay values and dates. If needed, use a read-only SQL query:
   ```sql
   SELECT d.case_id, d.category, d.subject_id, d.sample_id,
          e.reported_assay AS edc_assay, l.assay_result AS lims_assay
   FROM public.discrepancy_cases AS d
   LEFT JOIN public.edc_snapshot AS e USING (subject_id)
   LEFT JOIN public.lims_snapshot AS l USING (sample_id)
   WHERE d.case_id = 'CASE-001';
   ```
5. Compare record presence, mapped IDs, dates and values. Do not treat the proposed assay or LIMS result as an independently established source of truth.
6. Review the associated row in **Simulated Correction Evidence Detail** for intended operation and `NOT_COMMITTED` status.
7. If you need to demonstrate hypothetical resolution, use [WI-002](../controlled-documents/WI-002-discrepancy-preview.md). Do not apply permanent corrections.

## Expected interpretation
A case is documented, **not necessarily resolved**. All 13 example cases show fictional `TRAINING_APPROVED` status, not CLOSED. All proposed changes remain `NOT_COMMITTED`.

## Troubleshooting
If two filtered tables show different counts, check whether both **Target System** and **Case Category** filters are active. Clear all filters, then apply one at a time.

**Evidence:** record case ID, category, original values, proposed action, rationale, and observation date.