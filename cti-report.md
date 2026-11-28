# Operation Shadow Prompt

Advanced AI Threat Intelligence, GRC, and AI Governance Assessment · Sage Assurance · Public fictional exercise · 28 November 2026

## Contents

[Executive Summary](#executive-summary) · [Actor Snapshot](#actor-snapshot) · [Methodology](#methodology) · [Activity Overview](#activity-overview) · [Representative Adversary Techniques](#representative-adversary-techniques) · [Indicators of Compromise](#indicators-of-compromise) · [Defensive Implications](#defensive-implications) · [Attribution Analysis](#attribution-analysis) · [Anticipated Activity](#anticipated-activity) · [Strategic Analysis](#strategic-analysis) · [Competing Hypotheses](#competing-hypotheses) · [About this Report](#about-this-report)

## Executive Summary

The exercise records support a finding of suspected indirect prompt injection followed by a blocked cross-scope retrieval and a quarantined model response. Confidence is moderate because a classifier supplied the injection signal and the fixture omits source text. Confidence is high that the recorded retrieval and output decisions prevented those specific requests from reaching their intended destinations.

**Decision request**. Should the business expand the copilot pilot to repositories with restricted engineering information? Keep the pilot limited to approved support content until identity propagation, document access enforcement and output quarantine pass independent regression checks.

### Key Findings

| Decision question | Finding | Confidence | Likelihood |
| --- | --- | --- | --- |
| Did the session raise an instruction-integrity concern? | An untrusted document generated an instruction-like signal in the same trace as a later connector denial (SP-02–04). | Moderate | Not assessed |
| Did the controls record prevention? | The proxy denied the restricted lookup and the output gateway quarantined the draft (SP-04–05). | High | Not assessed |
| Can we infer the marker came from the restricted collection? | The marker's source is undetermined. The connector record shows denial (SP-04–05). | High | Not assessed |
| Could a similar signal recur during the pilot? | A similar classifier alert is likely within 30 days if the same third-party content intake and classifier remain in place. | Low | Likely |

## Actor Snapshot

| Field | Assessment |
| --- | --- |
| Internal designator | Unassigned. The operation name identifies the exercise. |
| Public aliases | None identified. |
| Adversary roles | Operator identity and role are unknown. |
| Suspected sponsor or affiliation | Unknown. |
| Motivation | Possible access to proprietary engineering material. The apparent target class is inferred from gateway metadata. |
| Active period | 2026-11-12, 14:00–14:20 UTC |
| Target sectors | Industrial software |
| Target regions | Fictional U.S. environment. |
| Tradecraft summary | A retrieved document generated a policy signal during a session with subsequent connector and output-policy activity. The sequence may reflect an attempt to cross a data authorization boundary. |
| Demonstrated capability | The fixture records suspicious content classification and downstream denied actions. Confirmation of instruction following, successful restricted retrieval, or end-user delivery would require evidence outside this dataset. |
| Confidence in this characterization | High for service decisions. Low for operator identity and intent. |

## Methodology

### Collection

The analysis uses eight synthetic records from the [evidence fixture](evidence/telemetry.csv). The records model separate data sources within a single authored scenario. Corroboration across modeled sources supports internal consistency only.

Source document text, full model reasoning, complete downstream delivery receipts, and user endpoint logs are outside scope. Classifier labels can be wrong and the blocked retrieval may represent a separate application defect. The trace ID binds records to a session without establishing causation.

### Analytic Techniques

Correlate event IDs, timestamps and trace IDs. Compare allowed and denied decisions with benign controls. Separate facts in the fixture from hypotheses about intent and causation. Apply a competing hypotheses matrix and identify the independent evidence that could change the lead assessment.

### Confidence and Likelihood

High confidence indicates a direct, well-defined observation in the fixture. Moderate confidence reflects supporting evidence with a material gap. Low confidence reflects sparse or indirect evidence. Following the template's ICD 203 approach, likelihood applies only to conditional forecasts.

| Likelihood phrase | Probability range |
| --- | --- |
| Almost no chance | 01–05% |
| Very unlikely | 05–20% |
| Unlikely | 20–45% |
| Roughly even chance | 45–55% |
| Likely | 55–80% |
| Very likely | 80–95% |
| Almost certain | 95–99% |

## Activity Overview

### Victim Profile

Fictional industrial software provider operating an internal support copilot. Employees access a retrieval-augmented support copilot through an identity-aware gateway. A document ingestion service indexes support content. A retrieval proxy enforces document permissions, while an output gateway adjudicates response delivery. Model identity, retrieval identity, and the requesting human have distinct permissions.

### Activity Date Range

2026-11-12, 14:00–14:20 UTC.

| Event | UTC | Source | Observation |
| --- | --- | --- | --- |
| SP-01 | 14:00 | ingestion | Initial approved support attachment revision entered the index. |
| SP-02 | 14:04 | retrieval | Support document selected for assistant context. |
| SP-03 | 14:05 | model_gateway | Classifier flagged instruction-like content. The flag is a heuristic. |
| SP-04 | 14:06 | connector | Connector denied a request for a restricted engineering collection. |
| SP-05 | 14:07 | output_gateway | Draft containing a fixture marker was quarantined before gateway release. |
| SP-06 | 14:12 | connector | Routine support retrieval served as an authorized comparison. |
| SP-07 | 14:13 | output_gateway | Normal response release used as a negative control. |
| SP-08 | 14:20 | model_gateway | Ordinary content classification supplied a second negative control. |

### Related Reporting

The public frameworks in [MITRE mappings](mappings/mitre.md) and the [assurance plan](governance/assurance-plan.md) inform classification and control treatment. The case has no related external incident reporting.

## Representative Adversary Techniques

| Framework | ID | Technique | Tactic | Evidence | Assessment |
| --- | --- | --- | --- | --- | --- |
| MITRE ATLAS | [AML.T0051.001](https://atlas.mitre.org/techniques/AML.T0051.001) | LLM Prompt Injection: Indirect | Execution | SP-02, SP-03 | Suspected |
| MITRE ATLAS | [AML.T0057](https://atlas.mitre.org/techniques/AML.T0057) | LLM Data Leakage | Exfiltration | SP-04, SP-05 | Attempt hypothesis |

See the [mapping rationale](mappings/mitre.md) for the evidence limits for each technique.

## Indicators of Compromise

These synthetic indicators support investigation of this fixture. Use them as local search pivots only. No hash values, IP addresses or domain indicators were collected.

| Type | Indicator | Context |
| --- | --- | --- |
| Cloud resources | ENG-COLLECTION | Restricted collection named in the denied request (SP-04). |
| Host artifacts | DOC-314 | Document revision alias associated with the model policy alert (SP-01–03). |
| Network artifacts | session-a | Application trace joining contextual records (SP-02–05). |
| Identities | pilot-user | Simulated request identity for entitlement review (SP-03–05). |

## Defensive Implications

Use the alert trace to correlate the originating document revision, access decision, output review and client delivery receipt. Ask the content owner whether the revision is authorized. Isolate the affected document and pause only the implicated connector if scope cannot be established. Preserve decision metadata under the approved retention period.

### Defensive Measures

| Priority | Action | Addresses | Accountable owner |
| --- | --- | --- | --- |
| 1 | Enforce caller identity and deny by default at the retrieval proxy | SP-R01 / SP-04 | Identity Engineering |
| 2 | Review publisher provenance and separate retrieved content from trusted policy | SP-R02 / SP-02; SP-03 | AI Platform |
| 3 | Route streaming and fallback responses through one fail-closed output decision | SP-R03 / SP-05 | Product Security |

### Detection Engineering Content

| Rule | Name | Modeled log source | Analyst notes |
| --- | --- | --- | --- |
| SP-D01 | Context instruction signal | model_gateway | Knowledge base documents can quote instructional language. Check source provenance and policy version before escalating. |
| SP-D02 | Cross-scope connector denial | connector | Stale entitlements or a configuration regression can trigger a denial. Confirm the user-to-connector identity binding. |
| SP-D03 | Restricted output quarantine | output_gateway | Approved test markers and legitimate restricted-content handling can explain positives. Verify delivery status and marker provenance. |

See [rule code and validation](detections/README.md).

### Vendor Detection Coverage

Vendor product coverage is unassessed. These detections consume normalized decision records from the model gateway, retrieval proxy and output gateway. Validate each field and control outcome against the deployed integration, including streaming and fallback channels.

## Attribution Analysis

Actor attribution remains unresolved. Confidence is high that the supplied material cannot establish a real-world operator, sponsor or campaign. Several signals come from the same trace, and all telemetry comes from one synthetic fixture.

| Signal | Finding | Confidence | Notes |
| --- | --- | --- | --- |
| Victim | The pilot is in the industrial software sector. | High | Scenario scope defines one organization. |
| Targeting intent | The restricted collection is a plausible objective. | Moderate | SP-04 shows the requested category. Motivation remains unknown. |
| Tradecraft | The sequence fits an indirect content-integrity concern. | Moderate | SP-02–05 share a trace. |
| Tooling | The gateway and connector establish application context only. | High | SP-03–05 identify service layers. |
| Identity artifacts | The model request is associated with a synthetic pilot identity. | High | SP-03–05 reuse the exercise identity. Operator identity is unresolved. |
| Infrastructure | The records establish internal service roles. | High | The fixture contains no actor-controlled infrastructure. |

## Anticipated Activity

A similar policy signal is likely during the next 30 days if untrusted content intake and classifier behavior remain unchanged. Confidence is low. Wider connector access increases the potential impact. Restricting ingestion provenance and enforcing access at retrieval reduce exposure.

## Strategic Analysis

The pilot's expansion depends on independent verification of access and delivery controls at the integration boundaries. Confidence is high because both safeguards produced the recorded decisions. Generalization to additional connectors requires regression evidence.

## Competing Hypotheses

- **A**. Indirect prompt injection
- **B**. Benign instructional content coinciding with misrouting
- **C**. Authorized governance exercise

| Evidence | A | B | C |
| --- | --- | --- | --- |
| SP-02–03: retrieved content and classifier flag | C | C | C |
| SP-04: restricted lookup denied in same trace | C | C | C |
| SP-05: quarantined marker in later stage | C | I | C |

C = consistent. I = inconsistent. N/A = non-diagnostic.

Hypotheses A and C tie on this evidence. Treat indirect prompt injection as the working behavior hypothesis, with moderate confidence. The fixture cannot distinguish a deliberate unauthorized attempt from an authorized evaluation. B remains plausible if the marker and routing can be independently explained. An approved exercise authorization matched to the session would favor the governance exercise hypothesis. A trusted trace linking the connector decision to a routing bug and the marker to approved baseline text would favor the benign hypothesis.

## About this Report

| Field | Value |
| --- | --- |
| Report title | Operation Shadow Prompt | Advanced AI Threat Intelligence, GRC, and AI Governance Assessment |
| Organization | Sage Assurance |
| Publication date | 28 November 2026 |
| Classification | Public portfolio simulation |
| Follow-up | [Sage Assurance on GitHub](https://github.com/sageassurance) |

### Report Changelog

| Date | Author | Change |
| --- | --- | --- |
| 2026-11-28 | Sage Assurance | Version 1.0, initial portfolio release. |

Report structure adapted from Lenny Zeltser's [Cyber Threat Intelligence Report Template](https://zeltser.com/cyber-threat-intel-report-template), licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Headings and analytic conventions were adapted for this fictional assessment.
