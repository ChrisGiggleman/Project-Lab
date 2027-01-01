# Lab 12 — Linux storage health, SMART and firmware assessment (MNT-003)

**Assessment:** January 1, 2027  
**Disposition:** Accepted with documented exceptions; closed for the authorized read-only assessment and documentation scope.  
**Baseline:** [SOC-008B acceptance](11-security-patch-management-and-recovery.md), repository `main` at commit `8b225b1bd808d67c1d911325eaa4f1a500e5733d`.

## 1. Objective, scope and change control

A SMART daemon advisory about possible Seagate firmware availability appeared during the previous controlled reboot review. The objective was to identify the affected physical drive, assess the five installed drives and their filesystem/operational dependencies, evaluate the vendor bulletin and prioritize evidence-based recovery and maintenance work. An advisory alone is not a drive failure.

This is a personal training environment: Linux Mint 22.3 XFCE, kernel 7.0.0-56-generic, Intel Core i7-3820, 32 GB RAM, five SATA HDDs, mount-dependent Docker/containerd storage, Wazuh single-node and native agent, Uptime Kuma, auditd, rsyslog, libvirt/KVM, and Timeshift RSYNC snapshots. No service, storage or security configuration changes were authorized.

| Checkpoint | Result |
|---|---|
| MNT-003.00 | Repository and five baseline documents reviewed; main identical to accepted SOC-008B commit. |
| MNT-003.01 | Host, five physical HDDs, root/EFI and all four data mounts identified; utilization and swap verified (8/8 inventory criteria). |
| MNT-003.02 | Smartmontools installed, SMART daemon active/enabled and default monitoring configuration read; registration coverage subsequently confirmed in .04. Warning notification delivery not tested. |
| MNT-003.03 | Five existing SMART data sets, attributes and extended error/self-test logs collected without starting new tests. |
| MNT-003.04 | Six retained journal boot records; targeted kernel storage search and five EXT4 metadata/counter checks completed; all five HDDs registered with smartd. |
| MNT-003.05 | Seagate documents 207931 and 213891 reviewed; CC49 listed for affected model. Individual serial-specific lookup returned no results (operator-reported). Firmware installation deferred. |
| MNT-003.06 | Operator accepted continued operation with documented monitoring and recovery limitations, firmware deferral and proposed backup priorities. |
| MNT-003.07 | Final read-only infrastructure validation accepted (13/13 criteria). |
| MNT-003.08 | Operator separately approved documentation-only publication to main, with sensitive identifiers excluded and existing files/branches preserved. |

No package installation or upgrade, firmware flash, new SMART short/extended self-test, filesystem repair or integrity scan, restart/reboot, unmount, partition or storage migration, destructive benchmark, or change to Docker/application backups was requested or observed in the supplied assessment evidence. Routine monitoring and the existing backup schedule continued. The publication authorization is documentation only and does not authorize later remediation.

## 2. Physical storage and filesystem inventory (08:11 EST)

Device letters were independently checked before SMART and final mount validation; they are not persistent physical identifiers. Filesystems are configured with persistent identification, as documented in [Lab 02](02-storage-and-recovery.md). All five disks are Seagate 7,200-RPM SATA rotational HDDs, nominal aggregate 6 TB. The five additional zero-capacity generic USB block devices appeared to be empty card-reader interfaces and were excluded from the HDD assessment.

| Observed device | Model / reported family | Nominal capacity | Firmware | SATA interface / observed link | Mount |
|---|---|---:|---|---|---|
| /dev/sda | ST3500418AS / Barracuda 7200.12 | 500 GB | CC46 | SATA 2.6, 3.0 Gb/s | /srv/media |
| /dev/sdb | ST2000DM001-1ER164 / Barracuda 7200.14 (AF) | 2 TB | CC26 | SATA 3.1, 6.0 Gb/s; current 3.0 Gb/s | / and /boot/efi |
| /dev/sdc | ST3500418AS / Barracuda 7200.12 | 500 GB | CC49 | SATA 2.6, 3.0 Gb/s | /srv/scratch |
| /dev/sdd | ST1000DM003-1CH162 / Barracuda 7200.14 (AF) | 1 TB | CC56 | SATA 3.0, 6.0 Gb/s | /srv/backups |
| /dev/sde | ST2000DM001-1CH164 / Barracuda 7200.14 (AF) | 2 TB | CC26 | SATA 3.0, 6.0 Gb/s | /srv/homelab |

The two 500 GB HDDs report 512-byte logical/physical sectors; the larger drives report 512-byte logical and 4096-byte physical sectors. The reduced negotiated SATA rate on the OS disk is an observed link characteristic, not proof of an interface failure.

| Filesystem | Observed partition | Type | Size / used / available (reported) | Use |
|---|---|---|---|---:|
| / | /dev/sdb2 | ext4 | 1.8T / 14G / 1.7T | 1% |
| /boot/efi | /dev/sdb1 | vfat | 511M / 12M / 500M | 3% |
| /srv/homelab | /dev/sde1 | ext4 | 1.8T / 19G / 1.8T | 2% |
| /srv/backups | /dev/sdd1 | ext4 | 916G / 11G / 896G | 2% |
| /srv/media | /dev/sda1 | ext4 | 458G / 40K / 453G | 1% |
| /srv/scratch | /dev/sdc1 | ext4 | 458G / 32K / 453G | 1% |

Values are from df's human-readable output and rounded percentages (not exact decimal GB). The 2 GiB swapfile was active with zero usage. No immediate capacity issue was observed.

## 3. SMART monitoring baseline (08:16 EST)

Smartmontools package `7.4-2build1` and both `smartctl` and `smartd` version 7.4 were installed. The smartmontools.service alias resolved to the same active, running, enabled unit; no drop-ins were reported. The running daemon used `smartd -n` (foreground daemon option). The displayed active default configuration was:

```text
DEVICESCAN -d removable -n standby -m [recipient omitted] -M exec /usr/share/smartmontools/smartd-runner
```

Automatic discovery accommodates removable devices; low-power standby polling is configured; a notification recipient/handler is present. These are configuration observations, not proof of delivery. No explicit `-s` self-test schedule appeared in the displayed config. The drives themselves reported automatic offline data collection enabled; this is not an operator-started SMART self-test. Current boot registration logs independently confirmed /dev/sda through /dev/sde and the summary of five ATA/SATA, zero SCSI/SAS and zero NVMe monitored devices.

## 4. SMART data collection and findings (08:19 EST)

The collection guarded host and expected model/firmware/transport against device-letter changes. It used read-only information, health, capability, attribute and extended log queries with legacy fallback, suppressed device serial/WWN output, and requested skipping standby/unsupported power checks. All five drives were active or idle, SMART-capable and enabled, each command returned exit code 0, and each health assessment reported PASSED. No displayed normalized attribute reported a threshold failure.

| Attribute (raw unless stated) | Media sda | OS sdb | Scratch sdc | Backups sdd | HomeLab sde |
|---|---:|---:|---:|---:|---:|
| 5 Reallocated sectors | 0 | 0 | 0 | 0 | 0 |
| 9 Power-on hours | 10,838 | 4,193 | 13,126 | 30,960 | 3,539 |
| 10 Spin retries | 0 | 0 | 0 | 0 | 0 |
| 4 Start/stop count | 6,207 | 4,515 | 4,014 | 7,634 | 2,231 |
| 12 Power cycles | 1,152 | 463 | 991 | 835 | 464 |
| 187 Reported uncorrectable | 0 | 0 | 0 | 0 | 0 |
| 188 Command timeout (as displayed) | 196615 | 0 0 0 | 2 | 0 0 0 | 0 0 0 |
| 194 Temperature °C | 28 | 28 | 28 | 37 | 44 |
| 197 Current pending sectors | 0 | 0 | 0 | 0 | 0 |
| 198 Offline uncorrectable | 0 | 0 | 0 | 0 | 0 |
| 199 UDMA CRC errors | 0 | 0 | 0 | 0 | 0 |

All five extended comprehensive error logs displayed no recorded errors. Attribute 188 contains nonzero vendor-specific raw data on the two 500 GB disks; it is not valid to interpret the media value as 196,615 separate failures. Seagate cautions against overinterpreting proprietary individual raw SMART values; large read/seek/ECC values were not treated as failure counts. Normalized values and observed thresholds, other attributes, historical tests and OS logs were considered together. There is no previous comparable attribute snapshot in this checkpoint to establish a trend.

### Existing self-test evidence (not newly initiated)

| Drive | Recorded passing entries | Latest extended result | Current power-on hours minus latest extended hours | Drive-reported extended-test polling time |
|---|---:|---|---:|---:|
| Media | 13 | Completed without error at 10,656 h | 182 h | 85 min |
| OS | 2 | Completed without error at 4,013 h | 180 h | 208 min |
| Scratch | 5 | Completed without error at 12,944 h | 182 h | 83 min |
| Backups | 2 | Completed without error at 30,778 h | 182 h | 115 min |
| HomeLab | 2 | Completed without error at 3,359 h | 180 h | 220 min |

All 24 displayed entries completed without error (6 extended and 18 short). These are the retained records, not all tests ever run; operating-hour offsets do not establish exact calendar dates. The device-reported test times are planning information, not authorization or measured new test durations.

## 5. Kernel storage and filesystem assessment (09:10 EST)

Six boot sessions were listed, beginning December 22, with gaps and an inconsistent first/last timestamp in the oldest listed session. Historical clock changes or gaps limit chronology and coverage; the cause of the inconsistent record was not independently established. A targeted search of retained kernel messages since December 22 examined I/O errors, media/uncorrectable errors, ATA command failures/reset/timeout/link-down patterns and EXT4/FAT/JBD2 storage-error/recovery patterns. No matching messages were returned (grep query exit status 1 with no entries). This is a bounded search, not proof that no storage error has ever occurred, and not an exhaustive kernel log or media scan.

| Mounted EXT4 filesystem | Reported state | Mount count | Last checked (reported metadata, local date) | Kernel errors / warnings | First / last error time |
|---|---|---:|---|---|---|
| / | clean | 8 | Dec 21, 2026 | 0 / 0 | 0 / 0 |
| /srv/homelab | clean | 6 | Dec 22, 2026 | 0 / 0 | 0 / 0 |
| /srv/backups | clean | 5 | Dec 22, 2026 | 0 / 0 | 0 / 0 |
| /srv/media | clean | 5 | Dec 22, 2026 | 0 / 0 | 0 / 0 |
| /srv/scratch | clean | 6 | Dec 22, 2026 | 0 / 0 | 0 / 0 |

Each reported error behavior Continue, maximum mount count -1 and check interval 0 (none). These are observations of existing configuration, not a recommendation to change it or proof of when a complete filesystem check occurred. The FAT EFI partition was mounted and included in journal pattern review but did not receive an EXT4 metadata check. The existing kernel counters and read-only superblock output are not equivalent to a full offline filesystem check or integrity scan.

## 6. Seagate firmware advisory and change decision

The SMART drive database reproduced the advisory only for the media drive (ST3500418AS, 500 GB, CC46), with references to Seagate KB 207931 and 213891. The other drive of the same reported model is already at CC49 and did not produce that warning.

- [Seagate KB 207931 — Firmware updates for Seagate products](https://www.seagate.com/support/kb/firmware-updates-for-seagate-products-207931en/): general guidance, not a release-specific security assessment.
- [Seagate KB 213891 — Barracuda 7200.12 firmware update](https://www.seagate.com/support/kb/barracuda-720012-firmware-update-213891en/): lists the ST3500418AS 500 GB model and CC49 firmware. Vendor guidance calls for checking the specific model and serial number and warns that an incorrect upgrade may destroy data or render a drive unusable.
- [Seagate Software and Firmware Downloads](https://www.seagate.com/support/downloads/): the operator confirmed the correct physical drive identity locally and reported no results from the serial-specific lookup on January 1. This does not disprove the model-level bulletin; individual eligibility remains unconfirmed.
- [Seagate SMART diagnostic interpretation](https://www.seagate.com/support/kb/how-do-i-interpret-smart-diagnostic-utilities-results-203971en/): vendor caveats on interpreting proprietary individual raw attributes using third-party software.

No firmware payload was downloaded or installed as part of the documented assessment. The official references did not establish a specific security vulnerability, release fix for the timeout attribute, or urgent installation requirement. Firmware CC49 on another drive does not prove applicability to this unit. **Operator-approved decision:** defer installation; retain the advisory as a maintenance exception. Any future firmware work must have explicit approval, verified individual compatibility, vendor instructions, independent recovery copies and a suitable controlled outage; replacement may be preferable to an uncertain flash. No such operation is authorized now.

## 7. Risk findings and proposed backlog

The observed condition is a point-in-time assessment, not a prediction of remaining drive life. No evidence currently justifies an emergency drive replacement, but the absence of reported errors cannot guarantee future reliability.

| Storage | Operational impact of loss | Current observations and recommended disposition |
|---|---|---|
| Media (sda) | Moderate | Firmware CC46 advisory, raw timeout attribute 196615; no corroborating media/CRC/log failure. Defer firmware, monitor. |
| OS (sdb) | Critical | No concerning media/CRC/SMART log indicators observed; routine monitoring; maintain independent recovery. |
| Scratch (sdc) | Lower | Raw timeout attribute 2; no corroborating media/CRC/log failure; monitor. |
| Backups (sdd) | Critical | Highest accumulated run time (30,960 h, ~3.53 equivalent continuous years) and start/stop count (7,634); no current media-error evidence. Local Timeshift and application backups share one physical recovery disk; prioritize protection outside this host. |
| HomeLab (sde) | Critical | Warmest observed disk at 44°C, reported recent maximum 45°C; no vendor operating-limit violation established. Trend temperature and assess airflow before proposing changes. |

| Proposed backlog | Priority | Acceptance evidence / boundary |
|---|---|---|
| BCP-002 — Off-host backup protection | High, recommended next | Independent failure domain, protected copies, integrity and actual restore verification; no new backup deployment authorized by this assessment. |
| BCP-001 — Wazuh application-consistent backup and disaster recovery | High | Design, isolated restore of manager/indexer/dashboard data and verify recovery; existing services preserved. |
| MNT-003A — Temperature monitoring | Medium | Establish trend for HomeLab drive; assess airflow and vendor operating limits. |
| MNT-003B — SMART monitoring enhancements | Medium | Verify alert delivery; compare attributes over time and evaluate a separately authorized self-test schedule. |
| BCP-003 — Timeshift recovery exercise | Medium | Separately scoped actual safe OS restore validation. |
| MNT-003C — Deferred firmware advisory | Low | Revisit only with individual drive compatibility, recovery readiness and separate change authorization. |

Subtask identifiers/priorities are proposed operational judgments reviewed with the operator, not completed work. Escalate on increasing reallocated/pending/uncorrectable sectors, new SMART health/self-test failures, recurring SATA/timeout or I/O errors, temperature excursions or sustained increase, filesystem error evidence, or failed backup/recovery verification. Preserve existing MNT-001/002/004/005, SOC-007 detector regression/original-login attribution, SCA, independent backup failure alerting, missing-drive and KVM guest validation backlog.

## 8. Final infrastructure validation (13:57 EST)

Host kernel remained 7.0.0-56-generic and boot time remained December 31, 15:32:48 EST. All six required filesystems were mounted on the previously verified partitions. Final validation was read-only; no deliberate availability disruption or manual application GUI test was performed in MNT-003.

| ID | Acceptance criterion | Result |
|---|---|---|
| 1 | Expected host | Pass |
| 2 | Expected kernel | Pass |
| 3 | Unchanged boot session | Pass |
| 4 | Required mounts | Pass — 6/6 root, EFI and four data mounts |
| 5 | Core critical units | Pass — Docker, containerd, Wazuh agent, auditd, rsyslog all active/running/enabled |
| 6 | SMART monitor | Pass — smartmontools active/running/enabled |
| 7 | Storage dependencies | Pass — RequiresMountsFor on Docker /srv/homelab/docker/engine and containerd /srv/homelab/docker/containerd |
| 8 | Docker data root and underlying filesystem | Pass — /srv/homelab/docker/engine on /dev/sde1 mounted at /srv/homelab |
| 9 | Container health | Pass — Wazuh manager, dashboard, indexer and Uptime Kuma, 4/4 healthy |
| 10 | Agent status | Pass — connected, last keepalive seven seconds before validation timestamp |
| 11 | Backup timer | Pass — last trigger Jan 1 03:00:01 EST; next scheduled Jan 2 03:00 EST |
| 12 | Backup inventory | Pass — 11 matching directories on dedicated backup filesystem, latest Jan 1 03:00:01 EST (08:00:01 UTC) |
| 13 | Failed system units | Pass — zero loaded failed units listed |

Docker Wazuh containers reported approximately 22 hours up, and Kuma approximately 11 hours up; uptime is not a measure of uninterrupted end-to-end availability. The backup directory check verifies presence, not archive integrity or restoration. Lab 11 independently verified the latest Jan 1 archive checksum/readability before this assessment and listed six Timeshift snapshots; neither archive integrity nor snapshot inventory was independently rechecked in MNT-003. The earlier isolated application restore in Lab 08 remains distinct from a restore of the latest copy. Wazuh restore, Timeshift restore and off-host copies remain outstanding.

**Final scorecard:** 5/5 SMART assessments passed, 24/24 displayed prior self-test records passed, 5/5 monitored HDDs, 5/5 EXT4 metadata clean with zero reported error/warning counters, no matching targeted retained kernel storage errors, 6/6 mounted filesystems, 6/6 active/enabled critical units including smartmontools, 4/4 healthy containers, 13/13 final infrastructure criteria. Accepted with limitations and no authorized infrastructure changes.

## 9. Reproducibility, evidence handling and lessons

Representative read-only commands used in the assessment are shown below. These are historical inspection methods, not authorization to flash, repair, conduct new tests or change monitoring. Reverify the host, model, firmware and current device/mount mapping before any device-specific query.

```bash
lsblk -d -e 7 -o NAME,PATH,TYPE,SIZE,VENDOR,MODEL,REV,TRAN,ROTA,RO
lsblk -e 7 -o NAME,TYPE,PKNAME,SIZE,FSTYPE,MOUNTPOINTS
findmnt -rn --mountpoint /srv/homelab -o TARGET,SOURCE,FSTYPE
systemctl show smartmontools.service -p ActiveState -p SubState -p UnitFileState
# Example only: reverify target by model/firmware/mount before using a device.
sudo smartctl -d sat -q noserial -n standby,3,5 -i -H -c -A -l xerror,error -l xselftest,selftest /dev/sda
# Read existing EXT4 metadata only; never infer a complete scan from this.
sudo tune2fs -l /dev/sde1 | grep -E '^(Filesystem state|Errors behavior|Last checked|Mount count|Maximum mount count|Check interval|FS Error count):'
cat /sys/fs/ext4/sde1/errors_count
systemctl --failed --no-pager
```

References: [Ubuntu Noble smartctl(8)](https://manpages.ubuntu.com/manpages/noble/man8/smartctl.8.html), [Ubuntu Noble smartd.conf(5)](https://manpages.ubuntu.com/manpages/noble/man5/smartd.conf.5.html), and the Seagate bulletins above.

Evidence is transcribed from operator-supplied terminal outputs collected on January 1, plus the operator's reported serial-specific lookup result, explicit scope/deferral acceptance and manufacturer references. Public evidence deliberately omits drive serial numbers, WWNs, filesystem UUIDs, boot IDs, local usernames, network addresses, credentials, and raw screenshots/logs. The historical device letters and model/firmware values are published only as inventory context. A passing SMART status alone is insufficient; correlate attributes, stored tests, OS errors and operational resilience. Prefer staged read-only assessment, separately authorized remediation, and independently recoverable backups over unnecessary changes to functioning infrastructure.

[Linux lab index](README.md) · [Current handoff](HANDOFF.md) · [Project roadmap](../../ROADMAP.md) · [Change log](../../CHANGELOG.md)
