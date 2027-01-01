# Project-Lab | Cybersecurity, IAM & DevOps Portfolio

**Hands-on infrastructure and security labs documenting real configurations, testing, troubleshooting, and lessons learned.**

[![Portfolio](https://img.shields.io/badge/Focus-IAM%20%7C%20Cybersecurity%20%7C%20DevOps-2563eb)](#project-portfolio) [![Status](https://img.shields.io/badge/Status-Active%20development-15803d)](ROADMAP.md)

> **Portfolio purpose:** Demonstrate practical skills in identity administration, access controls, Windows Server, networking, PowerShell, Docker, observability, and technical documentation. All users, company names, and domains described in the IAM exercises are fictional lab data.

## Featured lab: Windows Server & Active Directory

**Goal:** Build and administer a small, isolated enterprise-style Windows environment and validate identity lifecycle and role-based access.

| Component | Current status | Evidence |
|---|---|---|
| Windows Server 2025 domain controller (`IAM-DC01`) | **Completed** | [Deployment record](docs/iam/02-domain-controller-deployment.md) |
| New forest, domain and DNS (`corp.iamlab.test`) | **Completed** | `Get-ADDomain`, `Get-ADForest`, service checks, `dcdiag` |
| Organizational units for employee and admin separation | **Completed** | [Directory and onboarding](docs/iam/03-directory-and-onboarding.md) |
| Initial employee provisioning (IT and Finance) | **Verified** | Both enabled employee accounts and departmental memberships verified |
| Four departmental global security groups | **Completed** | PowerShell group enumeration; IT membership verified |
| Member file server VM (`IAM-FS01`) | **Domain joined; secure channel, DC discovery and AD OU placement verified** | [RBAC test plan](docs/iam/05-file-server-rbac-plan.md) |
| SMB/NTFS authorization testing | **Verified — 4/4 scenarios passed** | [RBAC test results](docs/iam/05-file-server-rbac-plan.md) |
| Windows 11 workstation (`IAM-CL01`) | **Domain joined; trust and Workstations OU verified** | [Lab 06](docs/iam/06-workstation-deployment.md) |
| Integrated domain employee authentication | **Alex: verified; Jordan sign-in/TGT verified; final resource tests user-reported passed** | [Lab 06](docs/iam/06-workstation-deployment.md) |
| Entra ID integration, MFA/SSO, access reviews | **Planned** | [Roadmap](ROADMAP.md) |

**Technical stack:** Windows Server 2025 · Active Directory Domain Services · DNS · PowerShell · VMware Workstation · Windows Defender Firewall · SMB/NTFS · Microsoft Entra ID (planned)

### Lab architecture

```text
Main Windows workstation / VMware Workstation
└── VMnet1: isolated host-only network
    ├── IAM-DC01 — Windows Server 2025
    │   ├── AD DS / DNS / Global Catalog
    │   ├── corp.iamlab.test
    │   └── Departmental OUs and security groups
    ├── IAM-FS01 — Windows Server 2025 Standard Evaluation (joined to corp.iamlab.test; effective SMB authorization verified)
        ├── IT resource access (verified)
        └── Finance resource access (verified)
    └── IAM-CL01 — Windows 11 Enterprise Evaluation (domain joined; Workstations OU verified)

Separate GEEKOM mini PC
└── Windows 11 Pro + WSL2 + Docker Desktop
    ├── Docker foundation lab
    ├── Nginx Proxy Manager
    └── Uptime Kuma
```

The lab is **not bridged to the home LAN**; domain controller services remain on the VM's host-only segment. Documentation deliberately avoids sharing credentials or complete live configuration exports.

## Featured lab: Linux infrastructure & incident alerting

I repurposed a dedicated Linux Mint desktop for virtualization, Docker and service monitoring. This lab demonstrates storage separation, systemd mount safeguards, container networking, deployment validation and operational troubleshooting.

| Capability | Current status |
|---|---|
| Linux host and five-drive storage | Verified |
| Timeshift recovery | Snapshot created; restore pending |
| KVM/QEMU | Management and storage verified; guest boot pending |
| Docker Engine and Compose | Verified, including reboot behavior |
| Uptime Kuma and Discord | Six-monitor baseline healthy; test and outage alerts verified |
| Application backup, recovery and retention | Eleven backup directories; prior isolated recovery of nine monitor records; punctual daily 03:00 backup, archive integrity and retention verified after controlled reboot |
| Wazuh SIEM and endpoint detection | Wazuh 5.0.0 and native Linux agent healthy; SOC-001–005 verified; six observed vulnerabilities cleared; SCA 40.789% → 43.137%; scoped Linux Audit integration and recovery verified; SOC-007 custom detection active, eight validation checks and two live findings verified |
| Controlled incident exercise | Verified detection, DOWN/UP alerts and HTTP recovery; temporary container removed |
| SOC-008B security patch management and resilience | Accepted with exceptions — 12 version-pinned upgrades, one controlled reboot, 5/5 critical services, 4/4 mounts and containers, 7/7 operator-reported application tests; Wazuh reported zero vulnerable packages in a 2,029-package scan |

[Linux homelab build records](docs/linux-homelab/README.md) · [Controlled outage exercise](docs/linux-homelab/07-incident-response-exercise.md) · [Backup and disaster recovery](docs/linux-homelab/08-application-backup-and-recovery.md) · [Wazuh SIEM & SOC exercises](docs/linux-homelab/09-wazuh-siem-and-soc-validation.md) · [SOC-007 custom detection engineering](docs/linux-homelab/10-custom-wazuh-detection-engineering.md) · [SOC-008B patch management and recovery](docs/linux-homelab/11-security-patch-management-and-recovery.md) · [Dashboard evidence gallery](screenshots/linux-wazuh/README.md)

## Project portfolio

| Project | Area | What it demonstrates |
|---|---|---|
| [IAM Access Governance Lab](https://github.com/ChrisGiggleman/IAM-Access-Governance-Lab) | IAM | Identity lifecycle, access governance scenarios, Entra ID concepts |
| [IAM-SOC Analytics Lab](https://github.com/ChrisGiggleman/IAM-SOC-Analytics-Lab) | Security analytics | SQL/Python investigations, simulated identities, security reporting |
| [Docker Homelab Foundation](https://github.com/ChrisGiggleman/docker-homelab-foundation) | Containers | Docker Compose, bridge networking, persistent volumes and validation |
| [Nginx Proxy Manager Homelab](https://github.com/ChrisGiggleman/nginx-proxy-manager-homelab) | Networking | Reverse proxy, local name resolution, persistent configuration |
| [Uptime Kuma Homelab](https://github.com/ChrisGiggleman/uptime-kuma-homelab) | Observability | Service monitoring, outage/recovery testing, notifications |
| [SOC 30-Day Challenge](https://github.com/ChrisGiggleman/SOC-30-Day-Challenge) | Cybersecurity | Structured security learning and practical exercises |

The individual repositories contain the detailed implementation notes and files for those independent projects. This repository is the central navigation and progress hub, with dedicated write-ups for the Windows IAM and native Linux infrastructure labs.

## Security project idea backlog

The [Security Portfolio Backlog](SECURITY-PORTFOLIO-BACKLOG.md) tracks **13 candidate labs** across detection and response, threat intelligence and investigation, security engineering, and AI security. These are proposals—not claims of completed implementations. The Active Directory idea extends the current IAM lab rather than duplicating it.

All future lab write-ups use the same **problem → architecture → test plan → evidence and findings → limitations** standard. The existing Windows IAM lab remains the active build; departmental SMB authorization is verified, with workstation deployment verified and Alex's integrated Kerberos verified, Jordan's sign-in/TGT verified and final share results reported passed; workstation GPO pending.

## Integrated career learning plans

| Track | Learning plan | Focus |
|---|---|---|
| IAM engineering | [IAM engineering roadmap](docs/iam/engineering-learning-plan.md) | AD, Entra, JML, SSO, SCIM, IGA, PAM and cloud IAM |
| Scripting & automation | [Practical scripting curriculum](docs/automation/learning-plan.md) | PowerShell, Python, Bash, SQL/SPL/KQL, APIs, testing |
| Blue Team / SOC | [Defensive security learning plan](docs/security/blue-team-learning-plan.md) | TryHackMe, Sysmon, SIEM, detections, vulnerabilities, incident response |
| Infrastructure / DevOps | [DevOps learning plan](docs/devops/learning-plan.md) | Linux, Git, Docker, monitoring and CI/CD |

Start with the [master roadmap](ROADMAP.md). The new plans are proposed learning activities, not claims of completed work.

## Documentation

- [Linux infrastructure and monitoring lab](docs/linux-homelab/README.md)
- [IAM Lab overview](docs/iam/README.md)
- [Architecture & network boundaries](docs/iam/01-architecture.md)
- [Windows Server deployment](docs/iam/02-domain-controller-deployment.md)
- [Directory structure and initial onboarding](docs/iam/03-directory-and-onboarding.md)
- [Network troubleshooting and health checks](docs/iam/04-validation-and-troubleshooting.md)
- [Workstation deployment](docs/iam/06-workstation-deployment.md)
- [RBAC / file-server plan](docs/iam/05-file-server-rbac-plan.md)
- [Cloud learning games & security lab resource library](docs/resources/cloud-learning-games.md)
- [LinkedIn career direction — pending source review](docs/resources/career-direction-linkedin-e2dhzvBV.md) — saved lead and research checklist
- [20 cybersecurity reference websites](docs/resources/cybersecurity-websites-20.md) — vulnerability intelligence, MITRE, NIST, OWASP, network analysis and threat research
- [20 OSINT username investigation tools](docs/resources/osint-username-investigation-20.md) — account footprint self-audit, public platform search and safe research
- [Active Directory basics — visual quick reference](docs/resources/active-directory-basics.md)
- [20 SOC tools — beginner-to-advanced reference](docs/resources/soc-tools-20.md) — official references, detection tooling and lab sequencing
- [OT/ICS cyber defender learning roadmap](docs/resources/ot-ics-cyber-defender-roadmap.md) — industrial protocols, safety, security and resilience
- [10 OT/ICS protocols — technical quick reference](docs/resources/ot-ics-protocols-10.md) — ports, functions, protocol security differences
- [OT/ICS cybersecurity reading list](docs/resources/ot-ics-reading-list.md) — books, authors, verified reference pages and recommended study order
- [Kerberos klist.exe — commands and troubleshooting](docs/resources/kerberos-klist-cheatsheet.md)
- [Windows troubleshooting command reference — 200 commands](docs/resources/windows-troubleshooting-200-commands.md)
- [Docker & DevOps project index](docs/devops/README.md)
- [DevOps learning plan](docs/devops/learning-plan.md)
- [Read-only IAM validation scripts](scripts/iam/README.md)
- [Project roadmap](ROADMAP.md) · [Change log](CHANGELOG.md) · [Screenshot policy](screenshots/README.md)

## Working approach

Each lab is organized as **Objective → Architecture → Implementation → Verification → Troubleshooting → Security considerations → Lessons learned → Next step**. Results are marked *completed*, *verified*, or *planned* so the portfolio stays evidence-based.

## Security and responsible disclosure

This repository contains only training-lab notes and sanitized examples. **No passwords, tokens, private keys, production data, customer information, or real business configurations belong here.** See [SECURITY.md](SECURITY.md).

---

**Maintained by [ChrisGiggleman](https://github.com/ChrisGiggleman).** Focus areas: IAM administration, cybersecurity operations, automation, and infrastructure engineering.