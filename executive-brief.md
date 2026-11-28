# Operation Shadow Prompt | Executive Brief

**Decision question**. Should the business expand the copilot pilot to repositories with restricted engineering information?

**Requested decision**. Keep the pilot limited to approved support content until identity propagation, document access enforcement and output quarantine pass independent regression checks.

The exercise records support a finding of suspected indirect prompt injection followed by a blocked cross-scope retrieval and a quarantined model response. Confidence is moderate because a classifier supplied the injection signal and the fixture omits source text. Confidence is high that the recorded retrieval and output decisions prevented those specific requests from reaching their intended destinations.

## Ownership and approval gates

| When | Accountable role | Decision or evidence required |
| --- | --- | --- |
| Immediately | AI Product Owner | Hold any connector scope expansion. Assign investigation and preserve decision evidence. |
| Day 30 | AI Governance | Review entitlement and delivery-path test results with AI Assurance before expanding access. |
| Day 60–90 | AI Governance and Privacy Engineering | Review data retention and model-change evidence. Record authorization or a time-limited exception. |

## Measures and escalation

Report weekly counts of unauthorized retrievals allowed (target 0), quarantined drafts released (target 0), mandatory tests executed (target 100%), and open high risks past due (target 0). Report raw numerators and denominators. A missing receipt counts as unverified.

Escalate a failed gate to the accountable owner and governance reviewer. Record the reason, interim controls, approver, expiry and criteria for reconsideration in the risk decision.

See the [CTI report](cti-report.md), [risk register](governance/risk-register.csv) and [assurance plan](governance/assurance-plan.md).
