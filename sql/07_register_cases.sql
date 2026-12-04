-- Register findings for investigation; this does not approve or change source data.
CREATE TABLE IF NOT EXISTS discrepancy_cases (
 case_id TEXT PRIMARY KEY, patient_id TEXT NOT NULL, subject_id TEXT NOT NULL,
 sample_id TEXT NOT NULL, category TEXT NOT NULL,
 target_system TEXT NOT NULL CHECK(target_system IN ('EDC','LIMS')),
 proposed_assay NUMERIC(8,2) NOT NULL, reference_date DATE NOT NULL,
 investigation_note TEXT NOT NULL,
 case_status TEXT NOT NULL DEFAULT 'OPEN' CHECK(case_status IN ('OPEN','TRAINING_APPROVED','CLOSED')),
 training_reviewer TEXT, training_decision_note TEXT,
 CONSTRAINT unique_subject_case UNIQUE (subject_id)
);
INSERT INTO discrepancy_cases (case_id,patient_id,subject_id,sample_id,category,target_system,proposed_assay,reference_date,investigation_note) VALUES
('CASE-001','PAT-1007','SUBJ-007','SMP-007','VALUE_MISMATCH','EDC','8.60','2026-10-07','Assay values disagree; training assumption uses the LIMS value, not independent evidence.'),
('CASE-002','PAT-1014','SUBJ-014','SMP-014','MISSING_LIMS','LIMS','15.20','2026-10-14','Sample row absent from synthetic LIMS fixture; confirm lab record before insertion.'),
('CASE-003','PAT-1019','SUBJ-019','SMP-019','VALUE_MISMATCH','EDC','14.40','2026-10-19','Assay values disagree; training assumption uses the LIMS value, not independent evidence.'),
('CASE-004','PAT-1025','SUBJ-025','SMP-025','MISSING_EDC','EDC','17.30','2026-10-25','Visit row absent from synthetic EDC fixture; confirm visit before insertion.'),
('CASE-005','PAT-1031','SUBJ-031','SMP-031','VALUE_MISMATCH','EDC','20.20','2026-10-31','Assay values disagree; training assumption uses the LIMS value, not independent evidence.'),
('CASE-006','PAT-1044','SUBJ-044','SMP-044','VALUE_MISMATCH','EDC','10.40','2026-11-13','Assay values disagree; training assumption uses the LIMS value, not independent evidence.'),
('CASE-007','PAT-1058','SUBJ-058','SMP-058','VALUE_MISMATCH','EDC','4.30','2026-10-04','Assay values disagree; training assumption uses the LIMS value, not independent evidence.'),
('CASE-008','PAT-1076','SUBJ-076','SMP-076','VALUE_MISMATCH','EDC','13.00','2026-10-22','Assay values disagree; training assumption uses the LIMS value, not independent evidence.'),
('CASE-009','PAT-1088','SUBJ-088','SMP-088','MISSING_LIMS','LIMS','18.80','2026-11-03','Sample row absent from synthetic LIMS fixture; confirm lab record before insertion.'),
('CASE-010','PAT-1090','SUBJ-090','SMP-090','MISSING_EDC','EDC','6.90','2026-11-05','Visit row absent from synthetic EDC fixture; confirm visit before insertion.'),
('CASE-011','PAT-1103','SUBJ-103','SMP-103','VALUE_MISMATCH','EDC','16.40','2026-11-18','Assay values disagree; training assumption uses the LIMS value, not independent evidence.'),
('CASE-012','PAT-1129','SUBJ-129','SMP-129','VALUE_MISMATCH','EDC','16.10','2026-10-21','Assay values disagree; training assumption uses the LIMS value, not independent evidence.'),
('CASE-013','PAT-1141','SUBJ-141','SMP-141','MISSING_EDC','EDC','2.60','2026-11-02','Visit row absent from synthetic EDC fixture; confirm visit before insertion.')
ON CONFLICT(case_id) DO NOTHING;
SELECT category,COUNT(*) FROM discrepancy_cases GROUP BY category ORDER BY category;
