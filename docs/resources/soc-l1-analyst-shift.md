# SOC Level 1 analyst — shift workflow and simulation

**Status:** Reference and proposed exercise; not implemented or verified. Added 2026-12-14.

Source: user-supplied infographic, “A day in the life of a SOC L1 Analyst,” credited to HAXCAMP (@haxcamp_). The schedule below is paraphrased; the original artwork is not redistributed. Actual shifts and escalation policies vary by organization.

| Illustrative time | Activity | Proposed lab exercise |
|---|---|---|
| 09:00 | Handover | Review outstanding cases and previous shift notes |
| 09:30 | Alert queue | Prioritize alerts by severity and business impact |
| 10:00 | Triage | Validate affected identity, endpoint and process; classify alerts |
| 11:30 | Phishing inbox | Analyze synthetic email headers and indicators without opening unsafe content |
| 13:00 | Break | Practice coverage and escalation continuity; follow local policy |
| 14:00 | Investigation | Build an evidence-backed timeline from logs |
| 15:30 | L2 escalation | Submit a case with evidence, scope, confidence and recommended next action |
| 16:30 | Documentation and tuning | Record false positives and propose tested detection adjustments |
| 17:30 | Handover notes | Summarize unresolved cases, owners and next actions |

## Proposed implementation

Start with the existing isolated AD lab (IAM-DC01, IAM-FS01, IAM-CL01), Windows event logs, and planned Wazuh deployment. Add Sysmon and other tooling incrementally after resource and network checks. Splunk, Sentinel, Wireshark and ticketing integrations are optional future extensions, not prerequisites.

Practice benign synthetic events: failed and successful logons, approved test group changes, denied file access, and simulated phishing messages. Review event IDs in context, correlate evidence, distinguish false positives from confirmed suspicious activity, and document uncertainty. Do not execute malware, contact suspicious URLs, upload sensitive artifacts to external services, or use employer systems.

## Case template

- Case ID, analyst, UTC timestamps and status
- Alert source, severity, affected fictional user/host and business impact
- Evidence and timeline (sanitized), queries and event IDs
- Classification and confidence, alternative explanations
- Recommended containment or escalation, owner and next action
- Closure rationale and potential detection improvements

## Acceptance criteria (proposed)

Complete a simulated shift with a prioritized queue, at least one benign alert and one controlled suspicious scenario, an evidence-backed escalation, a tested tuning proposal, and a handover. Record actual results separately; do not label planned work as passed.

Related: [Blue Team learning plan](../security/blue-team-learning-plan.md), [SOC tools reference](soc-tools-20.md), [master roadmap](../../ROADMAP.md).
