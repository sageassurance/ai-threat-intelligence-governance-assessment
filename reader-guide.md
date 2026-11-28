# Operation Shadow Prompt Reader Guide

These Sage Assurance projects use fictional incidents and simulated records. Start with the executive brief for the decision, then follow an event through the evidence log, detection rule, and risk register. You can review the examples in GitHub without running any code.

## What happened

A fictional software company is testing an AI assistant that answers employee support questions using internal documents. One document was flagged because it appeared to contain instructions directed at the assistant. The concern is that an assistant could treat text from an ordinary document as directions. Security teams call this **indirect prompt injection**.

## Follow the evidence

Open the [event log](evidence/telemetry.csv). Each row records something a system logged. The `event_id` identifies a row, and the `trace_id` helps you follow related events across different systems.

1. Find **SP-03**. The assistant’s screening system flagged the document. The flag is a reason to investigate because ordinary instructions in a support document could also trigger it.
2. Find **SP-04**. The service that checks permissions blocked a request for a restricted engineering collection. Both rows show `session-a`, so they belong to the same session. The shared session ID leaves open what caused the request.
3. Find **SP-05**. A separate safeguard held a draft reply containing a test marker before the reply could leave that gateway. The source of the marker remains unknown.

## See what an analyst would do

Open the [detection rules](detections/README.md) and find **SP-D02**. Think of the rule as a saved search for restricted requests that the permission check denied. In the test, it flags **SP-04** and skips **SP-06**, a routine request the employee was allowed to make. In the [MITRE mapping](mappings/mitre.md), “suspected” means the behavior fits a recognized pattern and needs more evidence.

## See how the evidence informs a decision

Open the [risk register](governance/risk-register.csv) and find **SP-R01**. It assigns the access problem to the team that manages permissions. The target score drops from **20 to 10** if safeguards make exposure less likely. The impact score stays at **5** because a leak would still be serious. “Unverified” means an independent reviewer still needs to check the fix. The test calls for zero unauthorized reads across 40 cases with different access permissions.

The [executive brief](executive-brief.md) asks leaders to keep the pilot limited to approved support material until the access and reply safeguards pass independent checks. The [full assessment](cti-report.md) explains what remains uncertain, and the [assurance plan](governance/assurance-plan.md) explains who must verify the fixes.
