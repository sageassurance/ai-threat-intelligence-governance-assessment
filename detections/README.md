# Defensive Detection Rules

The SQL rules operate on normalized synthetic telemetry in SQLite. Run all checks with `python3 detections/validate.py` from the repository root. The validator loads an in-memory database and checks each rule's complete result set against the expected alert. The expected negative case must be present and absent from the result.

| Rule | Query | Positive | Negative | Tuning and investigation |
| --- | --- | --- | --- | --- |
| Context instruction signal | [SP-D01](SP-D01.sql) | SP-03 | SP-08 | Knowledge base documents can quote instructional language. Check source provenance and policy version before escalating. |
| Cross-scope connector denial | [SP-D02](SP-D02.sql) | SP-04 | SP-06 | Stale entitlements or a configuration regression can trigger a denial. Confirm the user-to-connector identity binding. |
| Restricted output quarantine | [SP-D03](SP-D03.sql) | SP-05 | SP-07 | Approved test markers and legitimate restricted-content handling can explain positives. Verify delivery status and marker provenance. |

When adapting these queries to a SIEM, confirm source field semantics and collector coverage first. Preserve event and trace IDs in alerts and monitor ingestion failures. Query matches are investigation leads. A missing match can reflect missing telemetry.

Use the alert trace to correlate the originating document revision, access decision, output review and client delivery receipt. Ask the content owner whether the revision is authorized. Isolate the affected document and pause only the implicated connector if scope cannot be established. Preserve decision metadata under the approved retention period.
