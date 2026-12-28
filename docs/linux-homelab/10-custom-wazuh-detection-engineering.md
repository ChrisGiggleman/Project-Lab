# 10 — SOC-007: Custom Wazuh detection engineering

**Build period:** December 27–28, 2026  
**Status:** Verified in the local training lab. All eight controlled rule tests and both live detections passed; detector active and baseline restored. Reboot persistence of this new detector and its underlying audit rule remains pending.

## Objective and boundaries

Develop a narrow, reproducible custom detection for successful permission changes in the existing Linux Audit test directory. Validate the rule with genuine and synthetic events before activating a scheduled detector. Preserve the built-in ruleset, avoid automated containment, and use only a root-owned dedicated test file, never real system or credential files.

Environment: Linux Mint 22.3, native Wazuh 5.0.0 agent, single-node Wazuh manager/indexer/dashboard containers on the dedicated HomeLab filesystem. The existing mount-aware audit rule was active; auditd enabled, backlog and lost events zero. All four service containers were healthy and the agent connected at preflight.

## Architecture and rule

```text
Linux Audit (scoped directory rule)
  -> Wazuh native agent -> standard auditd normalization
  -> wazuh-events-v5-system-activity
  -> custom detector (one-minute schedule)
  -> wazuh-findings-v5-system-activity -> Discover investigation
```

The existing kernel rule watches writes and attribute changes on the dedicated test directory for 64-bit syscalls (not comprehensive host-wide audit coverage). Its key is `homelab_audit_test`. The original standard normalized-host permission/ACL detection was examined first; the same genuine chmod event had produced a Medium standard finding.

The new user-managed integration is `homelab-detection` (System Activity). The rule is **HomeLab - Monitored File Permission Change**, Medium, enabled, experimental, mapped to MITRE ATT&CK T1222 and T1222.002 (as presented by this Wazuh catalog, TA0112 Defense Impairment). See the [rule configuration reference](soc-007-file-permission-rule.yaml). This is a transcription of the accepted authoring configuration, not an exported engine object or an independently imported/tested copy.

All seven selection predicates must match:

| Normalized field | Required value |
|---|---|
| event.action | permission-changed |
| event.category | contains file |
| event.kind | event |
| event.outcome | success |
| wazuh.integration.name | auditd |
| rule.name | homelab_audit_test |
| file.directory | /srv/homelab/security-lab/audit |

The directory comparison is exact, not recursive. The rule intentionally detects authorized changes too; it does not distinguish attacker intent or require root, and it excludes failed changes and other file actions. The original login identity was not established by the sampled audit events (AUID unset).

## Development and validation

1. Created the integration and rule in Draft, then reviewed the Draft-to-Test promotion (one integration and one rule added).
2. Test space had no root decoder; the UI explicitly indicated standard-space normalization before execution of the selected Test integration. No custom decoder was added.
3. Used /var/log/audit/audit.log as the explicit location for final isolated tests. Replayed genuine existing events, and made labeled synthetic changes to individual fields to exercise rejection.
4. Checked both normalized fields and the Detection tab; zero matches alone was not considered sufficient.

| Case | Input | Normalized fields | Expected / actual matches | Result |
|---|---|---:|---|---|
| PT-01 | Genuine successful chmod with correct key and directory | 38 | 1 / 1 | Pass |
| NT-01 | Synthetic incorrect audit key, correct directory | 38 | 0 / 0 | Pass |
| NT-02 | Synthetic other directory, original key | 38 | 0 / 0 | Pass |
| NT-03 | Genuine tee -a openat event; action accessed, success | 38 | 0 / 0 | Pass |
| NT-04 | Synthetic chmod failure (success=no, exit=-13); action permission-changed, outcome failure | 38 | 0 / 0 | Pass |
| NT-05 | Genuine unrelated sudo USER_CMD; category process/authentication, action sudo | 25 | 0 / 0 | Pass |
| Regression | Replay original genuine successful chmod after negative tests | 38 | 1 / 1 | Pass |
| Combined negative | Both incorrect key and outside directory; location omitted in this supplemental test | 38 | 0 / 0 | Pass |

All cases evaluated one rule. NT-02 initially included an extra quote in the PATH record, resulting in 17 fields, unknown outcome and missing key/path/action; that run was *invalid*, not counted as a pass. Corrected input restored 38 fields and the intended isolated rejection. In the synthetic directory case, only PATH was changed, retaining the original encoded process title deliberately to isolate the normalized file.directory predicate. NT-01 and NT-02 were independently rerun with the correct log location after an earlier combined mutation. Genuine tee event describes opening a file for append, not proof of a subsequent write syscall.

The passing tests are scoped evidence, not a claim of universal detection accuracy. [Cropped log-test results and deployment evidence](../../screenshots/linux-wazuh/README.md#soc-007-custom-detection) accompany this record; full normalized data and raw captures were reviewed privately.

## Promotion and detector

Custom initially had zero integrations and no root decoder, no enrichments, discarded/unclassified indexing off, enabled. Reviewed the Test-to-Custom promotion: space settings update shown, one integration added, one rule added; no removals listed. The rule appeared enabled in Custom. No standard rules or detectors were intentionally modified.

| Setting | Observed |
|---|---|
| Detector | homelab-file-permission-detector |
| Space | Custom |
| Integration | homelab-detection |
| Source | wazuh-events-v5-system-activity |
| Schedule | Every 1 minute |
| Active rules | 1 (our Medium experimental rule) |
| Created | 2026-12-28 09:24:23 local |
| Status | Active |
| Automated action | None configured in this exercise |

[Promotion preview](../../screenshots/linux-wazuh/soc-007-promotion.webp) · [Active detector](../../screenshots/linux-wazuh/soc-007-detector.webp).

## Live investigation and restoration

A guarded root-only terminal exercise verified the actual mounted filesystem, active audit service and exact rule, root ownership, absence of symlinks, canonical test path and original mode 0600; SHA-256 was recorded locally. The test then applied 0400 and verified unchanged contents. After investigation, a second guarded exercise checked the original checksum and restored 0600 with root ownership and unchanged contents verified again. No sensitive file was modified.

| Evidence | Initial live test | Cleanup |
|---|---|---|
| Action | chmod 0400 | chmod 0600 |
| Previous mode (audit PATH) | 0100600 | 0100400 |
| Terminal operation time (EST) | 09:26:50 | 10:42:45 |
| Finding document timestamp (EST) | 09:26:54.356 | 10:42:55.930 |
| Exit code | 0 | 0 |
| Classification | True positive: authorized benign test | True positive: authorized cleanup |

Initial finding JSON confirmed custom rule title and distinct rule ID, Medium experimental severity, source auditd, agent on Linux Mint 22.3, effective root, permission-changed/success, audit key and exact target file. Original audit event start was 09:26:50.594 EST, so document timestamp minus event start was 3.762 seconds. This is **not a measured detector execution or dashboard-visibility latency**; the document may retain normalization time. Cleanup exact original event timestamp was not captured, so no precise cleanup latency is claimed. The final two-result search showed both commands and timestamps. The finding's wazuh.space.name was standard, consistent with the observed standard normalization pipeline; the custom detector/rule identity was confirmed separately.

Search in Discover, selecting findings rather than events and including the actual event time:

```text
wazuh-findings-v5*
wazuh.rule.title: "HomeLab - Monitored File Permission Change"
```

Initial search used the events pattern, then the correct findings pattern but a too-narrow time window. Expanding to four hours showed the original finding and later both findings. [Two-finding evidence](../../screenshots/linux-wazuh/soc-007-findings.webp). The fact that activity matched does not imply malicious activity or that every legitimate permission change is harmful. No containment required.

## Final acceptance

| Metric | Before | After |
|---|---:|---:|
| Total detectors | 31 | 32 |
| Active detectors | 23 | 24 |
| Inactive detectors | 8 | 8 |
| Standard detectors (by inventory) | 31 | 31 |
| Custom detectors | 0 | 1 |

Final full inventory transcribed from the dashboard: all 31 Standard entries and one active Custom detector with one rule. Counts and displayed statuses were consistent with baseline; not an exhaustive rule-by-rule configuration diff. Audit service PID unchanged, audit backlog/lost both zero, agent connected, Wazuh three containers and Uptime Kuma healthy (4/4). File mode and root ownership restored, SHA-256 unchanged. 

During the exercise, the operator installed three offered Linux Mint package updates (expat, glibc and libheif). A read-only health check reported no reboot-required marker, mounted lab disk, healthy 4/4 containers, connected agent, active kernel rule, active/exited enabled loader and zero lost/backlog. Exact installed package versions were not independently verified in this check. A controlled reboot and post-maintenance validation remain pending.

## Limitations and next step

- Scoped x86-64 lab rule and one monitored directory; no wider system hardening, recursive rule behavior, failed-change detection or automatic response validated.
- AUID unset in samples; do not infer authenticated actor from effective root. No actual attack conducted.
- Eight controlled rule checks and two observed live findings, not a comprehensive false-positive/false-negative rate. Rule remains experimental; no post-reboot custom detector or missing-mount test.
- Public evidence omits raw payloads, actual local usernames/paths under home, endpoint IDs, generated document/rule IDs, filesystem UUIDs, PIDs and file hashes. The dedicated test directory/key are retained for reproducibility; screenshots cropped to safe result or configuration regions.
- SOC-008: controlled patch-management follow-up and reboot validation (including audit and detector persistence); continue formal incident-reporting practice, remaining SCA assessment, Wazuh recovery and punctual backup verification. No claims of post-reboot success yet.

[Back to Linux homelab index](README.md)
