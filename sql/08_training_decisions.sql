-- EDUCATIONAL TRAINING DECISIONS ONLY: no real QA/clinical approval is represented.
-- For a real record, the reviewer must inspect independent source evidence and document rationale.
UPDATE discrepancy_cases
SET case_status='TRAINING_APPROVED',
    training_reviewer='Fictional QA Reviewer (training exercise)',
    training_decision_note='Simulated training authorization based on scripted fictional scenario; not clinical source-of-truth verification.'
WHERE case_status='OPEN';
SELECT case_status,COUNT(*) FROM discrepancy_cases GROUP BY case_status;
