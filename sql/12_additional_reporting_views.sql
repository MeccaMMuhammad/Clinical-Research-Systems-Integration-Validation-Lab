--
-- PostgreSQL database dump
--

\restrict WMArdbdRu6TygDRr6LLhcp8CFY4qmT29Dgm79ujVpZ8O50AX9NO3eGYMTAhn0bj

-- Dumped from database version 18.6 (Ubuntu 18.6-0ubuntu0.26.04.1)
-- Dumped by pg_dump version 18.6 (Ubuntu 18.6-0ubuntu0.26.04.1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: dashboard_correction_evidence; Type: VIEW; Schema: public; Owner: -
--

CREATE OR REPLACE VIEW public.dashboard_correction_evidence AS
 SELECT d.case_id,
    d.subject_id,
    d.sample_id,
    d.category,
    d.target_system,
        CASE
            WHEN (d.category = 'VALUE_MISMATCH'::text) THEN 'UPDATE'::text
            ELSE 'INSERT'::text
        END AS proposed_operation,
        CASE
            WHEN (d.target_system = 'EDC'::text) THEN 'edc_snapshot'::text
            WHEN (d.target_system = 'LIMS'::text) THEN 'lims_snapshot'::text
            ELSE NULL::text
        END AS target_table,
        CASE
            WHEN (d.target_system = 'EDC'::text) THEN d.subject_id
            ELSE d.sample_id
        END AS record_id,
        CASE
            WHEN (d.category = 'VALUE_MISMATCH'::text) THEN e.reported_assay
            ELSE NULL::numeric
        END AS original_assay,
    d.proposed_assay,
    d.reference_date,
    d.case_status,
    d.training_reviewer,
    d.training_decision_note,
    'PROPOSED_TRAINING_CORRECTION'::text AS evidence_type,
    'NOT_COMMITTED'::text AS application_status
   FROM (public.discrepancy_cases d
     LEFT JOIN public.edc_snapshot e ON ((d.subject_id = e.subject_id)));


--
-- Name: dashboard_discrepancy_cases; Type: VIEW; Schema: public; Owner: -
--

CREATE OR REPLACE VIEW public.dashboard_discrepancy_cases AS
 SELECT case_id,
    subject_id,
    patient_id,
    sample_id,
    category,
    target_system,
    proposed_assay,
    reference_date,
    investigation_note,
    case_status,
    training_reviewer,
    training_decision_note
   FROM public.discrepancy_cases;


--
-- Name: dashboard_validation_comparison; Type: VIEW; Schema: public; Owner: -
--

CREATE OR REPLACE VIEW public.dashboard_validation_comparison AS
 SELECT 'Original Baseline'::text AS validation_stage,
    dashboard_kpis.mapped_subjects AS total_subjects,
    dashboard_kpis.matched_subjects,
    dashboard_kpis.discrepancies,
    dashboard_kpis.match_pct AS match_rate_pct,
    'LIVE_BASELINE'::text AS evidence_status
   FROM public.dashboard_kpis
UNION ALL
 SELECT 'Temporary Correction Preview'::text AS validation_stage,
    150 AS total_subjects,
    150 AS matched_subjects,
    0 AS discrepancies,
    100.0 AS match_rate_pct,
    'PREVIOUSLY_VALIDATED_ROLLED_BACK'::text AS evidence_status;


--
-- PostgreSQL database dump complete
--

-- Grant read-only access to the dedicated Metabase reporting role.
-- Run after creating metabase_reader during database provisioning.
GRANT SELECT ON
    public.dashboard_discrepancy_cases,
    public.dashboard_correction_evidence,
    public.dashboard_validation_comparison
TO metabase_reader;

\unrestrict WMArdbdRu6TygDRr6LLhcp8CFY4qmT29Dgm79ujVpZ8O50AX9NO3eGYMTAhn0bj


