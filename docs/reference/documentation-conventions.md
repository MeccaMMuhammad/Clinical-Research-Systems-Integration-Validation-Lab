# Documentation conventions and control

**Documentation standard:** Diátaxis for reader intent; Canonical documentation style guidance for clarity and navigation. This guide is an educational portfolio convention, not proof of external certification.

## Reader-centred authoring
- Use sentence-case headings, active voice and direct instructions.
- Lead each page with its purpose, reader and prerequisites.
- Use one action per numbered step, give exact commands in fenced blocks and specify expected results separately.
- Explain prerequisites, destructive risks, rollback and recovery before instructions that change state.
- Avoid unexplained acronyms. Define clinical, SQL and reporting terminology where first used.
- Link related tutorial, how-to, reference and explanation pages rather than copying whole instructions.
- Keep examples runnable against the **synthetic local environment only**.

## Diátaxis boundaries
- **Tutorial:** learning-oriented, safe journey with a concrete outcome.
- **How-to:** goal-oriented sequence for a reader who already has basic context.
- **Reference:** precise descriptions of data fields, schemas, statuses and commands.
- **Explanation:** conceptual background, rationale and tradeoffs.

SOPs, WIs and validation records are a **separate control-oriented document family**; they may link to Diátaxis pages but are not fifth Diátaxis types.

## Controlled-document template
Header: document ID, title, revision, status, owner, effective date, approver. Sections: purpose, scope, responsibility, definitions, prerequisites, procedure or policy, deviations, evidence, references, and revision history.

**Do not invent approvals:** status is DRAFT/EDUCATIONAL; effective date and signatures remain unassigned. Use repository Git history for source versioning, not as a regulated QMS signature claim.

## Quality gates
1. Technical correctness against current SQL scripts and implemented views.
2. Reproducible command examples, with safe execution warnings.
3. Explicit baseline vs rolled-back preview labels.
4. Accessibility: meaningful link labels, table headers, image alt text.
5. Secret and synthetic-data checks before publication.
6. Broken-link and Markdown checks before commit.
7. Human review and revision log for material changes.

## Maintenance
When SQL schema or Metabase filtering changes, update the reference page first, then operational procedures, tests and README links. Retire outdated pages explicitly; do not quietly overwrite prior approved documentation.