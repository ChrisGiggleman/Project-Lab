# 09 — Wazuh SIEM deployment and controlled SOC validation

**Build period:** December 26–27, 2026  
**Status:** Single-node Wazuh and native Linux agent operational; SOC-001–005 verified, including all three real-time FIM events and remediation of all six observed vulnerability findings. SOC-006 configuration assessment and scoped Linux Audit integration/recovery verified; broader hardening, reboot persistence validation, formal incident reporting and Wazuh recovery remain pending. Custom detection work subsequently verified in [Lab 10 (SOC-007)](10-custom-wazuh-detection-engineering.md).

## Objective and scope

Build an isolated, self-hosted security monitoring platform on the native Linux Mint infrastructure, validate an endpoint-to-dashboard detection pipeline, and practice evidence-driven alert triage without exposing management interfaces to the LAN or changing production system files for tests.

## Architecture

- Existing dedicated HOMELAB filesystem and Docker Engine; separate Docker Compose project.
- Wazuh 5.0.0 manager, indexer and dashboard, sourced from the official versioned Docker deployment; persistent named volumes under the dedicated Docker storage.
- Dashboard HTTPS and the Wazuh 5.x agent HTTPS listener published to loopback only. No published indexer or manager administration API ports. Uptime Kuma retains its independent loopback-only service.
- Native Linux agent 5.0.0, installed from the signed package repository, enabled at boot and connected using a certificate-validated, single-use enrollment token. The package was held to avoid unplanned version mismatch.
- Locally generated CA and component certificates; certificate chain and loopback SAN verified. Unique generated deployment credentials and root/private-key permissions checked locally. No credentials or key material in this repository.

## Deployment and troubleshooting evidence

| Check | Observed result |
|---|---|
| Hardware readiness | 8 logical CPUs, 31 GiB usable RAM, ample dedicated disk space, no conflicting ports; kernel memory mapping limit 1,048,576 |
| Compose validation | Three version-matched component images; merged configuration checked before deployment |
| First startup | All three components healthy, dashboard HTTPS returned 302; interactive login successful |
| Endpoint preparation | Manager-only recreation to publish local agent listener; other components healthy |
| Agent enrollment | Initial token minted but script stopped before use; agent inactive with no keys, unused token listed. Revoked that token, minted a replacement with protected temporary storage and redirected Docker exec input from /dev/null to avoid consuming the shell heredoc. Enrollment verified by connected state and dashboard |
| Agent baseline | Log collector, syscheck, modules, agent and execution daemon running; journald and package logs configured. SCA, inventory and rootcheck enabled; vulnerability inventory and SCA subsequently evaluated (SOC-005/006); rootcheck output not independently evaluated |
| Unexpected host restart (Dec 27) | All five disks mounted, Docker active/enabled, all four containers healthy, native agent active/enabled and connected. Approximately 21 GiB memory available; no swap in use |

A temporary analysis directory was configured for real-time file monitoring only, with root ownership and restricted permissions. The original agent configuration was backed up, the staged config was validated, and only the native agent was restarted. Existing 12-hour system scan interval, five-minute inventory synchronization and monitoring of system paths were retained. The new initial baseline finished in 62 seconds. No global changes were made to the existing Wazuh rules or active response policy.

## SOC evidence and classification

All controlled activity was performed on the authorized local lab host, not against external systems. Times in the table are local EST; approximate delays are differences between activity and displayed finding timestamps, not measured end-to-end display latency.

| Exercise | Method and observed finding | Severity | Result |
|---|---|---|---|
| SOC-001 — Privileged activity | Harmless sudo command; correlated local PAM/journal record at 12:22:10 with system-auth finding at about 12:22:18 | Low | Verified |
| SOC-002 — Alert triage | Investigated a high-severity persistence-path rule; correlated CRON PID, timestamp and command with legitimate packaged Anacron job | High | Closed as benign activity based on evidence |
| SOC-003 — Failed authentication | One intentional incorrect local sudo password followed by successful authentication; PAM failure 13:31:39, finding 13:31:50; account remained usable | Low | Verified |
| SOC-004A — File creation | Created designated 76-byte test file after baseline; 13:38:04 → 13:38:10 | Low | Verified |
| SOC-004B — Modification | Appended authorized text, size 76 → 156 bytes, different SHA-256 with same inode, ownership and mode; 13:40:43 → 13:40:50 | Medium | Verified |
| SOC-004C — Deletion | Verified exact modified hash and path, removed only designated test file; 13:42:55 → 13:43:00 | Medium | Verified |

The FIM dashboard ultimately displayed all three event actions (created, modified, deleted) for the same test file and endpoint. The file was removed; the monitored lab directory remains. Before deletion, the modification was independently confirmed by the terminal and dashboard. The local hash change was verified; hashes inside expanded Wazuh finding details were not separately compared.

### SOC-002 — Why high severity did not establish compromise

The rule title referenced sudo and a persistence path, but expanded event details showed CRON running as root, not an interactive sudo process. The journal had no corresponding sudo entry; filtering specifically for CRON returned an exact PID, command and time match. The command was the packaged Anacron compatibility job, checking for the legacy init script and avoiding invocation if systemd is present. Package ownership was confirmed and package verification reported no discrepancies. The systemd Anacron timer was healthy, the last service run exited successfully, and the systemd runtime directory was present.

The rule mapped to ATT&CK T1548.003 (Sudo and Sudo Caching), T1037.004 (RC Scripts), T1053.003 (Cron), with execution, persistence and privilege escalation tactics. These are possible technique associations, not proof of malicious activity. No containment or remediation was indicated for this event; the detection rule was kept enabled. Local package verification is supporting evidence, not proof of whole-host integrity.

## SOC-005 — Vulnerability discovery, triage and remediation

**Date:** December 27, 2026. **Disposition:** All six original findings cleared in the observed Wazuh inventory after authorized software removal.

The inventory identified six findings on the single Linux endpoint, all associated with `yt-dlp` (installed Debian package version `2024.04.09-1`, normalized by Wazuh to `2024.4.9`). Five were High and one Medium; none Critical or Low. The scanner's reported conditions were:

| Finding | Severity | Scanner-reported fixed version |
|---|---|---|
| CVE-2026-55404 | High | 2026.7.4 |
| CVE-2026-50574 | High | 2026.6.9 |
| CVE-2026-50023 | High | 2026.6.9 |
| CVE-2026-50019 | Medium | 2026.6.9 |
| CVE-2026-26331 | High | 2026.02.21 |
| CVE-2024-38519 | High | 2024.07.01 |

These values are recorded from the lab scanner, not independently verified vendor advisories. The standard repository candidate remained the installed version; the available Ubuntu backport (`2025.08.11-1~bpo24.04.1`) was older than several scanner-reported fixed versions. Rather than assume the backport resolved everything, the operator reviewed dependencies and simulated removal and upgrade before deciding.

- Hypnotix required yt-dlp; libmpv2 recommended it. Removal simulation proposed only Hypnotix and yt-dlp, not Celluloid or libmpv2. Both target applications were unused by the operator.
- Authorized APT removal began at 07:59:54 EST; only those two packages were removed, freeing 11.7 MB. No autoremove was performed.
- Package database and executable lookup confirmed yt-dlp absent; Hypnotix absent; Celluloid and libmpv2 still installed. Agent connected; four existing Docker containers healthy.
- Inventory initially still displayed six findings. Syscollector was configured for one-hour evaluation and five-minute synchronization. Later inventory displayed **No vulnerabilities found** (09:54 EST screenshot). The agent was restarted at 09:02 for the separate audit integration below, so the exact refresh trigger is not established.

| Reported inventory | Before | After |
|---|---:|---:|
| Critical | 0 | 0 |
| High | 5 | 0 |
| Medium | 1 | 0 |
| Low | 0 | 0 |
| Total | 6 | 0 |

This is a 100% reduction in the six observed findings, not proof that the host is vulnerability-free. No exploitation or blanket package upgrade was performed. Maintain periodic inventory and patch review.

**Evidence:** [Before — six findings](../../screenshots/linux-wazuh/soc-005-vulnerabilities-before.webp) · [After — no findings](../../screenshots/linux-wazuh/soc-005-vulnerabilities-after.webp).

## SOC-006 — Security configuration assessment and Linux Audit

The Wazuh Configuration Assessment dashboard evaluated the CIS Distribution Independent Linux Benchmark v2.0.0 (190 checks). Baseline and subsequent observations:

| Metric | Baseline | After audit integration | Net change |
|---|---:|---:|---:|
| Passed | 62 | 66 | +4 |
| Failed | 90 | 87 | -3 |
| Not applicable | 38 | 37 | -1 |
| Score | 40.789% | 43.137% | +2.348 percentage points |

Scores are passed/applicable checks (62/152 and 66/153). The second screenshot followed audit setup; individual changed checks were not independently compared, so the entire improvement is not attributed solely to auditd. This is a configuration benchmark observation, not formal compliance certification. Do not apply blanket server-hardening changes to a desktop that also hosts Docker and KVM; review applicability and operational impact before remediation.

**Evidence:** [Baseline](../../screenshots/linux-wazuh/soc-006-sca-before.webp) · [Reassessment](../../screenshots/linux-wazuh/soc-006-sca-after.webp).

### SOC-006C — Scoped Linux Audit telemetry

| Stage | Verified outcome |
|---|---|
| Preflight | auditd absent; simulated install required only auditd and libauparse0t64; ample log disk space |
| Installation | auditd version 1:3.1.2-2.1ubuntu0.1 installed and enabled; kernel auditing enabled, no active rules initially; lost=0, backlog=0 |
| Controlled rule | 64-bit syscall audit rule for write/attribute access only within the dedicated audit lab directory; key `homelab_audit_test`; no broad filesystem or immutable rule |
| Local event generation | Authorized file creation (openat), content replacement (openat with truncation), permission change (fchmodat); ausearch correlated syscall, PATH, process and successful outcome |
| Wazuh integration | Original configuration backed up locally; added audit-format collection of `/var/log/audit/audit.log`, validated log collector, restarted only native agent; agent connected and all containers healthy |
| End-to-end detection | Wazuh auditd USER_CMD finding for authorized sudo command, low severity and T1548.003 association; sample event.start 09:07:54.799 → finding timestamp 09:08:04.502 (about 9.7 seconds); exact display latency not measured |
| Rule-specific finding | DQL using auditd integration and `rule.name: "homelab_audit_test"` returned one Medium “File permissions or ACL changed” finding in the controlled directory |
| Mount-aware startup | Enabled root-owned oneshot service with auditd and dedicated filesystem ordering, expected filesystem identity check and duplicate prevention; service executed successfully with existing rule |
| Controlled recovery | Removed only the exact test rule, restarted only rule-loader service, restored original rule inventory; auditd PID unchanged, lost=0 and backlog=0; agent connected and four containers healthy |

Default audit log rotation observed: 8 MB maximum per log, five logs, ROTATE; suspend logging on disk-full/error. No long-term retention or off-host collection is established. The shell's audit login UID was unset (4294967295); sudo account and effective process evidence were available, but original-login identity attribution is incomplete. No PAM changes were made.

The dedicated volume uses a nonfatal boot mount setting. Loading the path rule from stock early audit rules could race the mount. Instead, the custom service requires the mounted filesystem and auditd, verifies the expected storage and loads the specific lab rule only if absent. Stock augenrules files were left intact. A manual global rules reload can clear this separate rule because the default compiled rules start with a clear operation; verify/restart the scoped loader after such maintenance. Controlled rule recovery passed, but cold boot, missing-drive behavior and service recovery across a full auditd restart have not been tested.

**Evidence:** [Audit permission change finding](../../screenshots/linux-wazuh/soc-006-audit-permission.webp). This is native Linux Audit rule validation with an existing Wazuh decoder/detection—not a custom Wazuh detection rule (SOC-007).

## Screenshot evidence

See the [sanitized Wazuh evidence gallery](../../screenshots/linux-wazuh/README.md) for all nine dashboard captures from SOC-001–006. Crops and opaque redactions remove endpoint identifiers and unrelated context; the original evidence remains private. No dashboard findings or metrics were synthesized.

## Analyst workflow

1. Generate controlled activity or preserve the time of an observed finding.
2. Correlate source logs, endpoint identity, command, process and outcome.
3. Search Wazuh findings using the endpoint and integration, then narrow by command, outcome or file path.
4. Expand suspicious findings and assess rule severity, evidence and context before classifying.
5. Record observed results, clean up authorized fixtures, preserve monitoring and distinguish pending work.

Useful generic DQL filters (replace the placeholder with the local endpoint name):
```text
wazuh.agent.name: "<LAB_ENDPOINT>" and wazuh.integration.name: system-auth
wazuh.agent.name: "<LAB_ENDPOINT>" and event.outcome: failure
wazuh.agent.name: "<LAB_ENDPOINT>" and file.path: *soc-fim-test.txt
```

## Security boundaries and remaining work

- The public record excludes raw terminal exports, personal account names, enrollment tokens, token IDs, CA/private keys, passwords, real addresses, filesystem UUIDs, image hashes and unrelated desktop screenshots.
- Only the native Linux endpoint is enrolled; no remote Windows or AD agents, LAN exposure, automatic incident containment or high-availability cluster has been implemented.
- FIM is verified for a dedicated test directory; existing system path coverage was not exhaustively tested. Real-time monitoring does not by itself establish who-data attribution.
- Agent health and host restart recovery do not replace Wazuh volume, configuration and credential recovery tests. Wazuh-specific backup/restore and retention remain pending.
- SOC-005 inventory/remediation and SOC-006 assessment/controlled audit integration are verified at the observed checkpoint; broader SCA remediation, original-login audit attribution, boot and missing-mount validation, full incident reporting and independent monitoring remain pending. See [Lab 10](10-custom-wazuh-detection-engineering.md) for subsequent custom Wazuh detection validation.

## Next step

Verify the next calendar backup and, at a planned restart, audit-rule persistence and corrected clock behavior. SOC-007 custom Wazuh detection rules were subsequently verified in [Lab 10](10-custom-wazuh-detection-engineering.md). Continue SOC-008 patch-management follow-up and planned reboot, then incident reporting; review remaining SCA checks by risk and applicability. Complete Wazuh backup and recovery before expanding endpoint enrollment.

[Back to Linux homelab index](README.md)
