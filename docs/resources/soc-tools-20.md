# 20 SOC Tools — Beginner-to-Advanced Reference

> A searchable guide from a user-provided **“20 SOC Tools To Go From: Beginner → Expert”** infographic, credited in the image to **HAXCAMP (@haxcamp_)**.

**Scope:** All **20 named entries** are included in their original numbering. The numbered order is from the image, **not** an evidence-based certification path or a claim that any tool alone makes someone an expert. MITRE ATT&CK is a knowledge framework rather than an installable SOC product. Actual licensing, prerequisites and cost depend on each vendor.

[Learning resource hub](cloud-learning-games.md) · [Blue Team / SOC study plan](../security/blue-team-learning-plan.md) · [20 security websites](cybersecurity-websites-20.md) · [OT/ICS defender roadmap](ot-ics-cyber-defender-roadmap.md)

## Complete list

| Image # | Tool / official resource | What to practice | Focus | Prior reference |
|---:|---|---|---|---|
| 1 | [Wazuh](https://documentation.wazuh.com/current/) | SIEM/XDR log collection and detection | SIEM / endpoint monitoring | Existing Blue Team plan |
| 2 | [Splunk](https://docs.splunk.com/) | Log search, SPL, security investigation | Log analytics / SIEM | Existing Blue Team plan |
| 3 | [Wireshark](https://www.wireshark.org/) | Packet capture review, protocol analysis | Network forensics | Existing Blue Team plan and website directory |
| 4 | [Sysmon](https://learn.microsoft.com/en-us/sysinternals/downloads/sysmon) | Detailed Windows process, file and network event telemetry | Windows endpoint telemetry | Existing Blue Team plan |
| 5 | [Sigma](https://sigmahq.io/) | Portable detection rule language and sharing | Detection engineering | Existing Blue Team plan and website directory |
| 6 | [CyberChef](https://gchq.github.io/CyberChef/) | Decode, transform, and inspect investigation artifacts | Artifact analysis | Existing website directory |
| 7 | [YARA](https://virustotal.github.io/yara/) | Pattern-matching rules for file and malware research | Detection / file analysis | Existing Blue Team plan |
| 8 | [Zeek](https://docs.zeek.org/en/current/) | Rich metadata and analysis of observed network traffic | Network security monitoring | Existing Blue Team plan and website directory |
| 9 | [Suricata](https://docs.suricata.io/en/latest/) | Network IDS/IPS and traffic inspection | Network detection | Existing Blue Team plan |
| 10 | [Velociraptor](https://docs.velociraptor.app/) | Endpoint visibility, collection, and DFIR investigation | DFIR / endpoint response | Existing Blue Team plan |
| 11 | [TheHive](https://docs.strangebee.com/thehive/) | Incident and case coordination | Incident management | Existing Blue Team plan |
| 12 | [Cortex](https://docs.strangebee.com/cortex/) | Automated analysis and observable enrichment | Incident enrichment | New in checked reference pages |
| 13 | [MISP](https://www.misp-project.org/) | Threat intelligence and IOC organization/sharing | Threat intelligence | Existing Blue Team plan |
| 14 | [OpenCTI](https://docs.opencti.io/latest/) | Threat intelligence knowledge modeling and relationships | Threat intelligence | New in checked reference pages |
| 15 | [Elastic Security](https://www.elastic.co/security) | Security analytics, detections, search and investigation | SIEM / security analytics | New in checked reference pages |
| 16 | [Graylog](https://graylog.org/) | Centralized logging and investigation | Log management | New in checked reference pages |
| 17 | [Hayabusa](https://github.com/Yamato-Security/hayabusa) | Fast Windows event-log triage and timeline output | Windows event investigations | New in checked reference pages |
| 18 | [osquery](https://www.osquery.io/) | Query endpoint state with SQL-like queries | Endpoint investigation | New in checked reference pages |
| 19 | [MITRE ATT&CK](https://attack.mitre.org/) | Common language for adversary behavior and detection coverage; a framework, not software | Threat modeling / mapping | Existing Blue Team plan and website directory |
| 20 | [Shuffle](https://shuffler.io/) | Security orchestration and response workflows | SOAR / automation | New in checked reference pages |

## Suggested practical sequence (not the infographic's exact ranking)

| Stage | Tools | Small, documentable lab result |
|---|---|---|
| 1. Understand data | Sysmon, Wireshark, CyberChef, MITRE ATT&CK | Observe an approved process/network event and explain it |
| 2. Ingest and analyze | Wazuh *or* Splunk; Sigma | Send one sample source to the SIEM, build/test a simple detection, record false positives |
| 3. Add network visibility | Zeek *or* Suricata | Study an approved packet capture and correlate with endpoint events |
| 4. Respond and investigate | Velociraptor, Hayabusa, YARA | Collect simulated endpoint artifacts and document an investigation |
| 5. Enrich and coordinate | TheHive, Cortex, MISP, OpenCTI | Case workflow using **synthetic** observables and enrichment |
| 6. Broaden platforms / automate | Elastic Security, Graylog, osquery, Shuffle | Compare tools or design a review-gated, non-destructive SOAR workflow |

**For the current Project-Lab:** Start with existing Windows domain audit events and a single SIEM option; there is no need to install all 20 tools. The [Blue Team plan](../security/blue-team-learning-plan.md) already includes most introductory tools. Record a selected experiment and its results before adding the next platform.

## Notes on overlaps and changing product terms

- The following were **already referenced** elsewhere in Project-Lab: Wazuh, Splunk, Wireshark, Sysmon, Sigma, CyberChef, YARA, Zeek, Suricata, Velociraptor, TheHive, MISP and MITRE ATT&CK.
- **Additional named tools from the image:** Cortex, OpenCTI, Elastic Security, Graylog, Hayabusa, osquery and Shuffle.
- **TheHive:** Use [StrangeBee's maintained documentation](https://docs.strangebee.com/thehive/). The legacy GitHub source repository was archived; consult current licensing and supported versions before deploying.
- Product and project links are bookmarks, **not** validation of installation, suitability, free tier, or completion.

## Safe practice rules

Only collect telemetry from owned/authorized systems, use simulated events and synthetic indicators, and keep credentials, internal hostnames, personal information and production logs out of public repositories. Deploy tools in isolation and check memory/CPU/disk requirements, data egress, license restrictions and rollback plans before running them in the homelab.

**Image attribution:** HAXCAMP (@haxcamp_), as credited in the shared infographic. **Cataloged:** December 4, 2026.
