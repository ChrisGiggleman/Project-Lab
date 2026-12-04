# OT/ICS Cyber Defender — Learning Roadmap

> A structured, searchable adaptation of the user-shared **“Life of an OT/ICS Cyber Defender”** infographic: from networking through PLC/SCADA fundamentals, legacy constraints and resilient OT security architecture.

**Status:** Reference and optional future learning track — **not a claim of OT work experience, professional qualifications or a deployed ICS lab.** The curve in the source image is a storytelling metaphor; real career paths differ and safety-first operations apply throughout.

[Project-Lab resource hub](cloud-learning-games.md) · [20 SOC tools](soc-tools-20.md) · [Blue Team / SOC plan](../security/blue-team-learning-plan.md) · [IAM / AD lab](../iam/README.md)

## Related OT/ICS reference pages

- [10 OT/ICS protocols every defender should know](ot-ics-protocols-10.md) — common identifiers/ports, protocol purposes, secure variants and safe defensive study.
- [OT/ICS cybersecurity reading list](ot-ics-reading-list.md) — nine named published books from the infographic, plus the separate upcoming-book placeholder.

## Four-stage progression

### Stage 1 — IT and networking foundation

| Topic from graphic | What it means / study objective |
|---|---|
| **Basic networking / TCP-IP** | IP addresses, switching, routing, DNS, segmentation and troubleshooting |
| **Linux / Windows** | Host management, service and event/log fundamentals |
| **Python** | Read and parse logs; simple defensive scripting |
| **Wireshark** | Passive packet analysis on authorized captures |
| **Firewalls** | Policy inspection and segmented lab network designs |
| **Active Directory** | Authentication, groups, directory roles and access control |
| **Risk basics** | Likelihood, consequence, scope and asset criticality |

### Stage 2 — OT systems and industrial protocols

| Topic from graphic | What it means / study objective |
|---|---|
| **Asset inventory** | Record hardware, firmware, owner, dependencies and criticality |
| **Purdue model** | Understand layered industrial network architecture as a *conceptual* model, not mandatory topology |
| **PLCs** | Understand programmable logic controllers and deterministic process control |
| **HMIs** | Human-machine interfaces and operator visibility |
| **SCADA** | Supervisory Control and Data Acquisition systems |
| **Historians** | Time-series operational data and dependencies |
| **Modbus** | Industrial protocol concepts, often lacking native authentication or encryption |
| **EtherNet/IP** | Industrial Ethernet and CIP-based messaging |
| **DNP3** | Supervisory communications in electric/water industries; features depend on deployment |
| **S7comm** | Siemens S7 family communications; behavior varies by hardware and configuration |

### Stage 3 — Real-world legacy and operational constraints

| Topic from graphic | What it means / study objective |
|---|---|
| **No downtime** | Maintenance often limited by availability and production commitments |
| **No patching (or constrained patching)** | Plan tested mitigations and approved maintenance windows when patching is infeasible |
| **Old systems** | Legacy OS, PLCs, unsupported products and long asset lifecycles |
| **Vendor access** | Remote access, identity, least privilege, accountability and session controls |
| **Compliance** | Document applicable sector-specific obligations and control gaps |
| **Safety first** | Personnel safety, physical processes, and consequence-informed changes |

### Stage 4 — OT/ICS security engineering

| Topic from graphic | What it means / study objective |
|---|---|
| **Vulnerability management** | Risk-rank known flaws in context of process safety and compensating controls |
| **OT network monitoring** | Passive monitoring; controlled topology and baselines |
| **Incident response** | Containment/playbooks with plant operations and safety approvals |
| **Threat hunting** | Investigate known-safe OT telemetry and process-aware behaviors |
| **ISA/IEC 62443** | Security zones/conduits, lifecycle and control requirements |
| **Zones and conduits** | Logical segmentation, trusted connectivity and permitted flows |
| **Secure architecture** | Defense in depth, least privilege and reliable recovery paths |
| **Risk assessment** | Assess safety, availability, operational and cyber consequences |
| **Resilience engineering** | Design recoverable operations, tested backups and manual contingencies |

## Relationship between IT security and OT security

| Dimension | Typical IT focus | Critical OT/ICS consideration |
|---|---|---|
| Priorities | Confidentiality, integrity and availability | **Human/process safety**, integrity and **availability** are essential and can outweigh convenience |
| Change management | Patch cycles, restarts, feature releases | Maintenance windows, vendor qualification and production constraints |
| Devices | Workstations, servers, cloud, phones | PLCs, HMIs, RTUs, gateways, historians, sensors and actuators |
| Networking | Enterprise LAN/WAN and internet/cloud connectivity | Industrial protocols, segmented networks, deterministic and process-aware traffic |
| Testing | Approved scanning and staged testing | Passive inspection preferred; **active scans can disrupt fragile equipment** |
| Incident handling | Endpoint isolation and IT recovery | Coordinate with operators and safety teams; abrupt isolation can affect physical processes |

## Official references and starting points

| Resource | Use |
|---|---|
| [NIST SP 800-82 Rev. 3 — Guide to OT Security](https://csrc.nist.gov/pubs/sp/800/82/r3/final) | Published baseline guidance about OT, ICS, risk and security controls |
| [NIST SP 800-82 Rev. 4 — Initial Public Draft](https://csrc.nist.gov/pubs/sp/800/82/r4/ipd) | **Draft**, not a finalized replacement as of December 4, 2026; track changes before relying on a future revision |
| [MITRE ATT&CK for ICS](https://attack.mitre.org/matrices/ics/) | Map known ICS adversary techniques to investigations and mitigations |
| [ISA/IEC 62443 standards overview](https://www.isa.org/standards-and-publications/isa-standards/isa-iec-62443-series-of-standards) | Learn security lifecycle requirements, zones and conduits; full standards may require purchase |
| [CISA ICS / OT cybersecurity resources](https://www.cisa.gov/topics/industrial-control-systems) | Government resources, advisories and practical guidance for OT stakeholders |
| [NIST Operational Technology Security resources](https://csrc.nist.gov/projects/operational-technology-security) | Research, publications and OT security references |
| [CISA OT asset inventory guidance (2025)](https://www.cisa.gov/sites/default/files/2025-08/joint-guide-foundations-for-OT-cybersecurity-asset-inventory-guidance_508c.pdf) | Foundations for defensible asset inventories and asset taxonomy |

### Suggested safe practice projects — simulated only

1. **Foundations:** Document a fictional plant network diagram and asset register; distinguish engineering stations, operators, controllers and historians.
2. **Traffic basics:** Use **pre-recorded, openly licensed training PCAPs** or self-generated benign simulation traffic to identify Modbus/DNP3/EtherNet/IP concepts in Wireshark. Never generate traffic toward a real controller.
3. **Detection:** Using synthetic log/packet metadata, draft a **review-only** alert for unexpected workstation-to-controller connections. Explain false positives, business context and safety checks.
4. **Architecture:** Draw sample zones and conduits under ISA/IEC 62443 concepts; list allowed pathways and access restrictions, including vendor access.
5. **Resilience:** Write a tabletop incident response scenario that involves operations leadership, safety stop criteria, offline backups and approved recovery processes. Keep the exercise theoretical.

## Homelab fit and restrictions

The existing **Project-Lab** environment is a Windows AD and Docker/DevOps sandbox rather than an OT/ICS plant. It can help with networking, Windows authentication, logs and SIEM basics but should **not be presented as industrial control system experience**. Adding PLC simulators, industrial protocol traffic or a mock control-system topology would require separate design, resource and isolation review.

**Do not** use destructive OT commands, live PLC interaction, vulnerability scanning, exploitation, replay or unsolicited probes against production, third-party, or internet-exposed industrial devices. Even valid IT troubleshooting steps can be unsafe for life-critical systems. Always coordinate any real-world change with owners, industrial engineering and safety personnel.

---

**Visual source:** User-shared “Life of an OT/ICS Cyber Defender” roadmap. All text here is a paraphrase/expansion for personal learning and GitHub navigation. **Compiled December 4, 2026.**
