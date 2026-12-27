# 09 — Wazuh SIEM deployment and controlled SOC validation

**Build period:** December 26–27, 2026  
**Status:** Single-node Wazuh and native Linux agent operational; SOC-001–004 verified, including all three real-time file-integrity events. Vulnerability investigation, SCA result validation, custom detections, formal incident reporting and Wazuh recovery remain pending.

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
| Agent baseline | Log collector, syscheck, modules, agent and execution daemon running; journald and package logs configured. SCA, inventory and rootcheck enabled, but their outputs have not yet been independently evaluated |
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
- Vulnerability inventory/analysis, SCA results, custom detection validation, full incident reporting and independent service monitoring remain planned.

## Next step

Verify continuous-operation power settings and the next calendar backup; continue SOC-005 vulnerability investigation, SOC-006 SCA, SOC-007 custom detection rules and SOC-008 incident reporting. Complete Wazuh backup and recovery before expanding endpoint enrollment.

[Back to Linux homelab index](README.md)
