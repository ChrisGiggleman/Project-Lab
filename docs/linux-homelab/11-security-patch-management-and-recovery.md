# 11 — SOC-008B: Enterprise Linux security patch management and infrastructure recovery

**Maintenance window:** December 31, 2026 – January 1, 2027 (EST)  
**Technical acceptance:** January 1, 2027 — accepted with documented exceptions  
**Disposition:** Closed for the approved maintenance scope; follow-up work remains open.  
**Environment:** Personal, owned Linux Mint 22.3 XFCE training host; Ubuntu Noble package base; kernel 7.0.0-56-generic; native Wazuh 5.0.0 agent; Docker Engine and containerd; Wazuh single-node manager/indexer/dashboard; Uptime Kuma 2.5.13.

## 1. Objective, architecture and boundaries

Demonstrate an enterprise-style Linux patch lifecycle: assess recovery readiness, inventory available updates, simulate dependencies, obtain explicit change authorization, install precisely scoped updates, validate system health, perform one separately authorized controlled reboot, and verify infrastructure and application recovery. This is a training environment, not a production system or a claim of professional production-system experience.

The operating system and four data filesystems are separated. The HomeLab filesystem holds Docker and containerd data roots; the dedicated backup filesystem holds Timeshift RSYNC snapshots and Uptime Kuma application backups. Both container services have systemd mount dependencies for their respective storage roots. The native agent sends telemetry to the local Wazuh manager; the manager, indexer and dashboard run in containers. Uptime Kuma runs separately, with its own daily backup timer. Host bindings for the dashboard, agent listener and monitoring application are loopback-only; the indexer is not published on a host port. This observation is not a comprehensive firewall/external-exposure assessment.

The approved work was restricted to the owned Linux host and the 12 named package upgrades. No kernel, Docker, Wazuh or GPU driver upgrades, additional package removals, unrelated configuration changes or manual service restarts were authorized. No additional reboot is authorized. See [Lab 08](08-application-backup-and-recovery.md), [Lab 09](09-wazuh-siem-and-soc-validation.md) and [Lab 10](10-custom-wazuh-detection-engineering.md) for the existing controls and earlier exercises.

## 2. Change-control record

| Checkpoint | Authorized action and observed result |
|---|---|
| SOC-008B.03 — Recovery readiness | Five Timeshift snapshots, ten Uptime Kuma backup directories; latest Dec 31 application archive and associated metadata checksums verified independently; actual restoration of that copy not performed. Earlier isolated restore was verified in Lab 08. |
| SOC-008B.04 — Metadata refresh | Operator authorized only refreshing APT metadata. Repositories returned successfully; an informational Wazuh i386 architecture notice did not block refresh. No repository configuration changed. |
| SOC-008B.05 — Inventory | Twelve available upgrades listed in Noble updates/security; no Docker, Wazuh, graphics or kernel updates in this transaction. |
| SOC-008B.06 — Simulation | Twelve upgrades, zero new installations, zero removals, zero deferred; no unresolved dependencies reported. |
| SOC-008B.07 — Baseline | Five critical services active, four healthy containers, four required data mounts, zero failed system units, clean package audit; no reboot marker. |
| SOC-008B.08 — Installation | Operator explicitly approved the 12 reviewed versions, necessary automatic service restarts and initramfs regeneration; accepted recovery limitations. Reboot explicitly excluded. |
| SOC-008B.09 — Post-patch checks | All 12 versions matched, no remaining upgrades in refreshed cached inventory, no package database/dependency errors, services and containers healthy, regenerated initramfs readable. |
| SOC-008B.10 — Reboot readiness | All five critical units enabled; mount dependencies and fstab checked; no parse/errors, one expected swapfile warning; libvirt socket activation observed. |
| SOC-008B.11 — Reboot | Operator separately approved exactly one normal system reboot, confirmed saved work and physical access, and accepted outstanding recovery limitations. |
| SOC-008B.12 — Infrastructure validation | New boot timestamp confirmed, automatic recovery and package persistence observed; boot journal exceptions retained. |
| SOC-008B.13–14A — Application validation | Agent, audit and logging status checked; backup timer, retention and archive integrity checked; Wazuh logs/scan, container health, port bindings and snapshot inventory examined. |
| SOC-008B.15 — Manual acceptance | Operator reported seven of seven application checks passed on Jan 1. |
| SOC-008B.16 — Documentation | Operator authorized documentation-only publication to Project-Lab, preservation of existing lab records and infrastructure, no PR or merge. |

**Separate operator-initiated change:** During the metadata-only phase the operator manually installed XFCE Clipman and its panel plugin (two new packages, zero upgrades/removals). This was outside the metadata-only change authorization and is recorded separately, not counted among the 12 patch upgrades. No clipboard contents are included.

### Reproducible assessment workflow

Commands below are historical examples, not authorization to run a new maintenance window. Assess the local system and review the exact proposed version list before every change. Do not reuse stale pinned versions.

```bash
sudo apt-get update
apt list --upgradable
sudo apt-get --simulate upgrade
```

Actual installation used `apt-get install --only-upgrade --no-install-recommends --no-remove` with each of the 12 explicit package/version pairs in the inventory below; it did not use an unrestricted distribution upgrade or an automatic yes flag. The proposed transaction and completed package output both matched the scope. Simulation is a dependency preview, not a guarantee against maintainer-script effects, service disruption or boot failure.

## 3. Patch inventory and implementation

| Package | Before | Approved, installed and post-reboot verified |
|---|---|---|
| cryptsetup | 2:2.7.0-1ubuntu4.2 | 2:2.7.0-1ubuntu4.4 |
| cryptsetup-bin | 2:2.7.0-1ubuntu4.2 | 2:2.7.0-1ubuntu4.4 |
| cryptsetup-initramfs | 2:2.7.0-1ubuntu4.2 | 2:2.7.0-1ubuntu4.4 |
| libcryptsetup12 | 2:2.7.0-1ubuntu4.2 | 2:2.7.0-1ubuntu4.4 |
| curl | 8.5.0-2ubuntu10.17 | 8.5.0-2ubuntu10.18 |
| libcurl3t64-gnutls | 8.5.0-2ubuntu10.17 | 8.5.0-2ubuntu10.18 |
| libcurl4t64 | 8.5.0-2ubuntu10.17 | 8.5.0-2ubuntu10.18 |
| libsqlite3-0 | 3.45.1-1ubuntu2.12 | 3.45.1-1ubuntu2.15 |
| libtirpc-common | 1.3.4+ds-1.1build1 | 1.3.4+ds-1.1ubuntu0.1 |
| libtirpc3t64 | 1.3.4+ds-1.1build1 | 1.3.4+ds-1.1ubuntu0.1 |
| rsyslog | 8.2312.0-3ubuntu9.7 | 8.2312.0-3ubuntu9.8 |
| sudo | 1.9.15p5-3ubuntu5.24.04.5 | 1.9.15p5-3ubuntu5.24.04.6 |

APT reported 12 upgraded, 0 newly installed, 0 to remove and 0 not upgraded (3,901 kB of archives). Package configuration and triggers completed without reported errors. Rsyslog reactivated at 13:32 EST on Dec 31; Docker, containerd, auditd and the agent retained activation times from Dec 27 until the planned reboot. Cryptsetup triggered regeneration of the existing kernel initramfs; both boot files were present and `lsinitramfs` successfully read the archive.

Before reboot, `dpkg --audit` returned no output, `apt-get check` reported no errors, and `apt list --upgradable` showed no further entries using the cached indexes. No reboot-required marker was present. Individual CVEs were not mapped to specific package changes; packages in the security/updates repositories were reviewed as a transaction. Zero cached pending packages is a point-in-time result, not a continuing guarantee.

## 4. Infrastructure recovery validation

The pre-reboot checks showed the five critical units enabled, Docker/containerd mount dependencies (`RequiresMountsFor`) resolved to the dedicated HomeLab mount, and UUID-based filesystem declarations resolved to existing devices. The fstab validation reported zero parse errors, zero errors and one warning concerning the regular-file swap source; active swap was independently observed. The inactive libvirtd daemon was consistent with its enabled/active socket; the modular virtqemud socket was not present. No change was made to libvirt.

The operator performed one controlled reboot using `sudo systemctl reboot`. Linux booted at 15:32:48 EST on Dec 31; the Jan 1 07:32:49 validation showed 16 hours uptime. The same kernel was running, and `systemd-analyze time` reported 86.622 seconds total including firmware and loader (50.447 seconds userspace; graphical target after 48.251 seconds in userspace).

| Validation | Observed outcome |
|---|---|
| Desktop access and new boot timestamp | Passed; operator returned terminal output following reboot. |
| Required data filesystems | 4/4 mounted automatically; Docker data on expected dedicated ext4 filesystem. |
| Docker, containerd, Wazuh agent, auditd, rsyslog | 5/5 active without requested manual starts. |
| Wazuh manager, indexer and dashboard | 3/3 healthy; started approximately 50 seconds after recorded boot; policy always. |
| Uptime Kuma | Healthy; initial server listening at 15:34:31 (103 seconds after recorded boot); policy unless-stopped. |
| Failed system units | 0 at validation. User-session portal errors were separately observed in journal. |
| Package persistence | 12/12 exact versions verified; no remaining upgrades in cached inventory; dpkg audit/dependency checks clean. |
| Swap | 2 GiB available, 0 used at validation. |
| Reboot requirement | No marker present. |
| Boot journal | Reviewed; documented non-blocking exceptions below, not a clean/error-free boot. |

| Critical unit | Activation relative to recorded boot |
|---|---:|
| auditd | 14 s |
| rsyslog | 17 s |
| containerd | 36 s |
| Docker | 53 s |
| Wazuh agent | 53 s |

These are measured activation times, not formal RTOs or evidence of full application readiness at activation. Container restart counts were zero when observed; that counter does not exclude deliberate stop/start operations.

Read-only verification methods: `uptime -s`, `systemd-analyze time`, `systemctl --failed`, `systemctl is-active`, `systemctl is-enabled`, `systemctl show`, `mountpoint`, `findmnt --verify`, `docker ps`, `docker inspect`, `docker info`, `journalctl -b -p err`, `dpkg-query -W`, `dpkg --audit` and `apt-get check`.

## 5. Application recovery and security validation

### Wazuh, auditing and logging

- Agent connected, all five expected agent processes running; keepalive four seconds before Jan 1 07:37:03 check; 4,151 generated events, zero failed control tasks. Recent SCA, inventory and FIM synchronization messages were normal; generated events are not a count of indexed findings.
- Linux Audit enabled; backlog and lost events both zero. The previously scoped 64-bit audit rule survived reboot. Search for its key returned no matches since boot; no deliberate new test file activity was performed. Post-reboot custom detector-specific regression and original-login attribution remain pending; general event search is not proof of those specific checks.
- Rsyslog configuration validation passed (`rsyslogd -N1`); service logs show successful socket acquisition and startup.
- Manager logs report a completed full vulnerability scan covering 2,029 packages: 0 skipped, 0 vulnerable, 0 not evaluated; sample duration 152 ms. An incremental feed synchronization downloaded 44 documents. This records the scanner's observed result, not proof of absence of vulnerabilities, completeness of security coverage or causality from these 12 updates.
- Indexer logs show scheduled index management; dashboard health requests returned HTTP 200. Operator subsequently confirmed authentication and post-reboot event search.

### Uptime Kuma scheduled backup and integrity

Existing daily timer triggered at 03:00:01 EST on Jan 1, with next scheduled occurrence on Jan 2 at 03:00. The service completed at 03:00:15 with result success and exit status zero.

| Evidence | Result |
|---|---|
| Dec 31 startup | Server listening 103 seconds after boot, before the overnight backup. |
| Scheduled backup | 14-second workflow; dedicated backup storage confirmed; clean database closure and graceful stop, archive, restart and service recovery. |
| Service recovery | Database connection and server listening at 03:00:10; approximately four seconds after graceful shutdown completion (not a measured monitor downtime). |
| Latest directory | Jan 1 03:00 EST, 1.2 MiB; independent archive SHA-256, gzip integrity and tar listing passed. |
| Metadata | Automated backup log reports compose configuration and image-info checksums OK; not separately rechecked in the supplied Jan 1 manual output. Dec 31 metadata had been independently verified. |
| Retention | 11 verified backup directories examined, zero expired removed; 30-day policy, minimum inventory and protected original recovery-tested copy retained. |
| Historical data | Operator reported monitor presence, reporting and retained history passed. |
| Timeshift | Six RSYNC snapshots, including pre-patch and post-reboot recovery points; status OK, approximately 961.9 GB free as reported by Timeshift. |

The Jan 1 backup archive is readable and checksum-matched; its actual isolated restoration was not performed. Lab 08 records a previous isolated application restore with SQLite integrity and nine monitor records recovered. Backup and retention automation survived reboot; backup copies and OS snapshots are still local.

## 6. Formal acceptance report

Seven manual tests were performed by the operator and reported **Pass** on Jan 1, 2027. These are operator-reported results (no new screenshots or independent GUI interaction were provided for these tests).

| ID | Test | Result |
|---|---|---|
| A | Wazuh Dashboard loads | Pass — operator-reported |
| B | Existing Wazuh authentication succeeds | Pass — operator-reported |
| C | Linux agent appears connected or active | Pass — operator-reported |
| D | Post-reboot security events are searchable | Pass — operator-reported |
| E | Uptime Kuma dashboard loads | Pass — operator-reported |
| F | Existing monitors are present and reporting | Pass — operator-reported |
| G | Historical monitoring data remains available | Pass — operator-reported |

**Final scorecard:** 12/12 package versions; five critical services active; four of four storage mounts and containers; zero failed system units at validation; seven of seven reported manual application tests. All approved technical maintenance work accepted with exceptions. Scope closed; no further changes are implied.

Evidence basis: operator's terminal transcripts of the APT refresh/inventory/simulation/install, pre/post-patch and reboot-readiness checks, Jan 1 post-boot service/namespace/storage/package validation, native agent/audit/logging checks, backup logs, container logs, vulnerability scan and Timeshift listing; explicit operator authorization and seven reported UI tests. Public evidence is transcribed and summarized, not raw log exports. Local identifiers, device UUIDs, LAN/container addresses, credentials, PIDs, raw authentication logs, and recovery/credential material have been omitted.

## 7. Exceptions, limitations and proposed maintenance backlog

The reboot journal showed recurring Nouveau graphics traps associated with RustDesk process IDs, missing video-decode firmware and EDID errors, XDG desktop portal user-service failures, a SMART daemon advisory about possible Seagate firmware availability, login keyring and USB HID warnings, and ECC-disabled/EDAC initialization messages. These did not prevent the demonstrated core SOC recovery. They are not yet root-caused; a firmware advisory does not establish drive failure, and temporal association does not establish RustDesk as the cause.

| ID | Proposed work | Priority / completion evidence |
|---|---|---|
| MNT-003 | Storage health and Seagate SMART/firmware assessment | High — read-only drive health assessment first; evaluate applicable firmware separately, no flash or replacement authorized. |
| BCP-001 | Wazuh backup and disaster recovery | High — define application-consistent backup, restore into an isolated environment and verify manager/indexer/dashboard data and service recovery. |
| BCP-002 | Off-host backup implementation | High — separate failure domain, verify integrity and recovery, protect secrets. |
| MNT-001 | RustDesk reliability investigation | Medium — correlate recurring processes/errors and measure remote-access stability before changes. |
| MNT-002 | NVIDIA/Nouveau graphics investigation | Medium — identify graphics/video firmware and driver compatibility before any driver change. |
| MNT-004 | XDG desktop portal troubleshooting | Medium — identify user-session unit failure and validate desktop behavior. |
| BCP-003 | Timeshift restore exercise | Medium — validate isolated/safe OS recovery; do not confuse snapshots with application backups. |
| MNT-005 | Keyring, EDAC and peripheral warnings | Low — assess cause and operational impact; preserve access and security controls. |

Priorities are proposed operational judgments, not confirmed root causes or a commitment to execute changes. Preserve additional previous track items: custom detector-specific post-reboot regression, original-login attribution, missing-storage scenario, independent backup-failure monitoring and KVM guest boot. No actual disaster recovery of Wazuh, Timeshift, or the Jan 1 application archive occurred in this exercise. Off-host backups remain outstanding.

## 8. Lessons learned and next step

- Separate metadata refresh, simulation, installation, restart and reboot authorization; document out-of-scope operator changes honestly.
- Use explicit version inventory and package guards; verify actual package state and dependencies after implementation and reboot.
- Validate startup dependencies and correct storage before reboot, then check service state, container health and real application behavior rather than treating a successful boot as sufficient.
- Distinguish automatic recovery from backup restoration; verify checksum and archive readability without claiming restore proved.
- Review error logs even when system-wide failed units are zero. Treat scanner findings and operational measurements as point-in-time observations.
- Recommended next work is read-only storage health assessment, then Wazuh backup/recovery planning and off-host copies. Separately authorize any remedial or infrastructure change.

[Linux lab index](README.md) · [Current handoff](HANDOFF.md) · [Project roadmap](../../ROADMAP.md) · [Change log](../../CHANGELOG.md)
