# Operation Shadow Prompt | MITRE Mappings

Framework labels describe behaviors and hypotheses. A blocked or suspected case is labeled at the row level. Review source descriptions before converting a mapping to a coverage claim.

| Framework | ID | Technique | Tactic | Evidence | Status | Rationale |
| --- | --- | --- | --- | --- | --- | --- |
| MITRE ATLAS | [AML.T0051.001](https://atlas.mitre.org/techniques/AML.T0051.001) | LLM Prompt Injection: Indirect | Execution | SP-02, SP-03 | Suspected | Document provenance and classifier flags are consistent with indirect injection. Missing content prevents confirmation. |
| MITRE ATLAS | [AML.T0057](https://atlas.mitre.org/techniques/AML.T0057) | LLM Data Leakage | Exfiltration | SP-04, SP-05 | Attempt hypothesis | Blocked retrieval and a quarantined draft are consistent with a possible disclosure attempt. Marker provenance remains unresolved. |

Evidence IDs resolve to [telemetry.csv](../evidence/telemetry.csv).
