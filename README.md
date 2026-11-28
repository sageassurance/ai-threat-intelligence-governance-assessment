# Operation Shadow Prompt

Advanced AI Threat Intelligence, GRC, and AI Governance Assessment

**Sage Assurance portfolio case study | Fictional scenario and synthetic evidence**

Employees access a retrieval-augmented support copilot through an identity-aware gateway. A document ingestion service indexes support content. A retrieval proxy enforces document permissions, while an output gateway adjudicates response delivery. Model identity, retrieval identity, and the requesting human have distinct permissions.

**Decision**. Keep the pilot limited to approved support content until identity propagation, document access enforcement and output quarantine pass independent regression checks.

| Deliverable | What it contains |
| --- | --- |
| [Plain-language reader guide](reader-guide.md) | A walkthrough of the evidence, alerts and decisions for readers new to cybersecurity |
| [Executive brief](executive-brief.md) | Decision request, accountable roles, approval gates and measures |
| [CTI assessment](cti-report.md) | Findings, confidence, chronology, competing hypotheses and defensive response |
| [Evidence and provenance](evidence/README.md) | Normalized telemetry, field definitions and limitations |
| [Detection rules](detections/README.md) | SQLite analytics, test cases, tuning guidance and triage |
| [MITRE mappings](mappings/mitre.md) | Technique-level evidence and mapping confidence limits |
| [Risk register](governance/risk-register.csv) | Inherent and target risk, owners, deadlines and closure evidence |
| [Governance and assurance plan](governance/assurance-plan.md) | Control crosswalk, stage gates and independent testing |

Run the defensive detection checks from the repository root with `python3 detections/validate.py`. The validator uses Python's standard library and the included offline fixture.

The organizations, identities, alerts and assets in the case study are fictional. The technical artifacts contain synthetic decision telemetry and defensive queries. Framework references describe applicable practices and techniques. Compliance status is outside the scope of the exercise.
