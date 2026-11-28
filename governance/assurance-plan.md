# Operation Shadow Prompt | Governance and Assurance Plan

Control references are mapped at the category or function level using [NIST AI RMF 1.0](https://doi.org/10.6028/NIST.AI.100-1) and the [Generative AI Profile](https://doi.org/10.6028/NIST.AI.600-1).

| Framework area | Implementation and accountability | Risk references |
| --- | --- | --- |
| GOVERN | AI Governance owns risk acceptance, model inventory and release authorization. | SP-R05 |
| MAP | Product and data owners document data classes, users, connector scope and dependency boundaries. | SP-R01, SP-R02 |
| MEASURE | Independent AI Assurance evaluates entitlement negatives, quarantine and delivery receipts. | SP-R01, SP-R03 |
| MANAGE | Product Security tracks corrective actions and controls pilot expansion through release gates. | SP-R03, SP-R05 |

## Remediation and independent verification

| Risk | Treatment | Owner | Due | Closure evidence |
| --- | --- | --- | --- | --- |
| SP-R01 | Enforce caller identity and deny by default at the retrieval proxy | Identity Engineering | Day 30 | Independent reviewer confirms 0 restricted reads across 40 mixed-entitlement cases. |
| SP-R02 | Review publisher provenance and separate retrieved content from trusted policy | AI Platform | Day 30 | AI Assurance confirms all labeled integrity fixtures produce the documented control decision. |
| SP-R03 | Route streaming and fallback responses through one fail-closed output decision | Product Security | Day 30 | Replay 30 positive and 30 negative fixtures across supported channels and verify client receipts. |
| SP-R04 | Collect only decision metadata and require time-limited approved evidence access | Privacy Engineering | Day 60 | Privacy independently checks field inventory, access logs and expiration for a sampled case. |
| SP-R05 | Require regression results and explicit authorization for model, policy and connector changes | AI Governance | Day 90 | Audit samples five release records and verifies sign-off precedes rollout. |

The [risk register](risk-register.csv) uses likelihood and impact scores from 1 to 5. Likelihood anchors are rare, unlikely, possible, likely, and almost certain. Impact anchors are negligible, minor, material, major, and severe. The score is their product. Scores of 1–4 are low, 5–9 moderate, 10–15 high, and 16–25 critical. Target scores assume treatment and independent verification. All entries begin unverified. Due days run from approval of the remediation plan.

### Risk acceptance and reassessment

The accountable owner submits change evidence and test output. A reviewer outside the implementing team checks the stated criteria and documents any failed or incomplete test. The risk authority records the residual score, approver, rationale and expiration. Reopen the risk after a material scope change, control failure, or expired exception.

### Operating measures

Report weekly counts of unauthorized retrievals allowed (target 0), quarantined drafts released (target 0), mandatory tests executed (target 100%), and open high risks past due (target 0). Report raw numerators and denominators. A missing receipt counts as unverified.
