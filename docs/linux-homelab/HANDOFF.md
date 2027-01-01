# Linux homelab checkpoint — 2027-01-01 (MNT-003)

## Current status — storage health assessment accepted and closed with exceptions

See [Lab 12 — MNT-003](12-storage-health-smart-and-firmware-assessment.md) for the complete evidence, accepted firmware deferral, risk findings, change-control record and limitations. SOC-008B and all previous lab checkpoints remain valid for their accepted scope.

- Five Seagate SATA HDDs identified and monitored; 5/5 SMART overall status passed with zero reallocated, pending, offline uncorrectable, reported uncorrectable and CRC counts; all 24 displayed historical self-tests passed. No new tests initiated. This is point-in-time evidence, not a failure guarantee.
- Five EXT4 filesystems reported clean with zero kernel error/warning counters; no matching targeted storage-error messages in retained logs since Dec 22 (six boot records, chronology/retention limitations). No full filesystem check or repair.
- Media drive ST3500418AS firmware CC46; manufacturer bulletin lists CC49 but serial-specific lookup returned no results (operator-reported). Operator approved deferral, monitoring of historical timeout attributes on the two 500 GB disks and temperature trend for HomeLab (44°C at assessment).
- Backup drive has 30,960 power-on hours; no current media failure indicators; off-host copies remain high priority. Recovery data is concentrated on one local backup drive.
- Final MNT-003 infrastructure verification: unchanged boot/kernel; 6/6 filesystems, 6/6 active/enabled units including SMART, 4/4 healthy containers, connected agent, preserved mount dependencies, 11 application backup directories, next 03:00 timer scheduled, zero failed services; 13/13 criteria passed. Backup archive/snapshot integrity and restore limitations from Lab 11 are unchanged.
- No infrastructure changes authorized or observed during MNT-003. Publication is documentation only; sanitized evidence excludes unique device and boot identifiers.

## Resume — proposed next work (requires separate authorization)

1. BCP-002: design independent off-host backup protection and verify integrity/actual recovery. BCP-001: application-consistent Wazuh backup and isolated manager/indexer/dashboard restore. BCP-003: separate safe Timeshift restoration exercise.
2. MNT-003A/B/C: temperature/airflow trend, SMART alert delivery and attribute trends, separately review self-test schedule; firmware remains deferred unless exact compatibility, recovery prerequisites and new authorization are established.
3. Preserve MNT-001/002/004 desktop/graphics/portal diagnostics and MNT-005 keyring/EDAC/peripheral warnings; no driver replacement or restart without approval.
4. Complete SOC-007 detector-specific post-reboot inventory/controlled regression and original-login attribution, risk-based SCA review and incident reporting. Retain independent backup failure notification, missing-storage validation, KVM guest boot, secure access and parallel Windows IAM work.

---

The following SOC-008B handoff is retained verbatim for historical context.

# Linux homelab checkpoint — 2027-01-01

## Current status — SOC-008B accepted and closed for approved maintenance scope

See [Lab 11 — SOC-008B](11-security-patch-management-and-recovery.md) for the full change-control, patch inventory, recovery validation, technical acceptance, exceptions and proposed maintenance backlog. The previous checkpoint is retained below for historical context.

- Twelve approved security/updates packages installed and exact versions verified after one separately authorized controlled reboot. No new packages or removals in the patch transaction; separately installed Clipman documented. No remaining cached upgrades, clean package/dependency checks, no reboot-required marker.
- Five critical services active and enabled; four required data mounts and four healthy Docker containers; dedicated Docker/containerd storage dependencies verified. Zero failed system units; boot journal exceptions remain.
- Native Wazuh agent connected, auditd enabled and scoped audit rule loaded (zero lost/backlog), Rsyslog configuration valid. Manager reports 2,029 packages scanned, zero vulnerable, skipped or not evaluated; not a guarantee of no vulnerabilities. Seven manual dashboard/monitor tests passed as reported by operator.
- Uptime Kuma listening 103 seconds after boot; Jan 1 03:00 backup completed in 14 seconds with graceful stop/start and retention. Eleven directories, protected initial backup retained; latest archive checksum and readability independently verified. Six Timeshift snapshots available. Latest archive restore, Wazuh-specific restore, Timeshift restore and off-host copies remain pending.

## Resume — proposed next work (not authorized yet)

1. MNT-003: read-only storage health and SMART/firmware advisory assessment; no firmware flash or disk changes.
2. BCP-001: design and isolated restore-test Wazuh recovery; BCP-002: off-host backup protection. BCP-003: separately scoped Timeshift restore exercise.
3. MNT-001/002/004: diagnose RustDesk/Nouveau and XDG portal errors; MNT-005: lower-priority keyring, EDAC and peripheral warnings. No driver replacement or restart without approval.
4. Complete SOC-007 detector-specific post-reboot read-only inventory and separately authorized controlled regression; custom audit event generation and original-login attribution still pending. General event search passed, not proof of detector-specific regression. Retain remaining SCA review and incident reporting.
5. Retain independent failure alerting, missing-storage validation, KVM guest boot, secure access design and the parallel Windows IAM milestones as separate work. No additional reboot, package installation, service restart or infrastructure modification authorized by documentation publication.

---

# Historical Linux homelab checkpoint — 2026-12-28

## Current status

This checkpoint preserves the Linux infrastructure track alongside the existing Windows IAM and earlier WSL2 tracks. See the [lab index](README.md) for evidence and architecture.

- Linux Mint host, four dedicated data mounts, swap and system health verified.
- Timeshift's first RSYNC system snapshot created; restore test pending.
- KVM management connection and dedicated VM pool verified; guest boot and missing-mount guard pending.
- Docker, containerd, Compose, dedicated roots and normal reboot behavior verified; simulated missing storage test pending.
- Uptime Kuma healthy, six permanent monitors configured, Discord test/DOWN/UP alerts verified.
- Temporary Nginx outage exercise accepted: two minutes of monitored downtime, 4 ms recovery response, HTTP 200 after recovery, temporary container removed. Monitor cleanup completed—reported.

- Uptime Kuma application backup, deployment metadata, isolated same-image recovery and SQLite integrity verified; nine monitor records recovered. Six verified real backups; lock contention and synthetic expiry tests passed. See [Lab 08](08-application-backup-and-recovery.md).
- Daily timer enabled for 03:00 local time; first unattended catch-up completed 06:21:30–06:21:59 on system resume (Dec 27). Latest archive and both deployment checksums independently verified. Retention protects the initial recovery-tested copy and at least three verified copies; no real backup deleted.
- Subsequent forced restart recovery verified: all five disks/mounts, four healthy containers and native agent connection. RTC corrected to UTC, and XFCE 4.18.3 inactivity sleep confirmed Never; next punctual 03:00 backup and post-clock-correction reboot not yet verified.
- Wazuh 5.0.0 manager, indexer, dashboard and one native Linux agent healthy; local-only TLS access. SOC-001 through SOC-004 verified, including all three FIM lifecycle events. See [Lab 09](09-wazuh-siem-and-soc-validation.md).
- SOC-005 vulnerability removal verified: six reported yt-dlp findings (five High, one Medium) cleared; only yt-dlp and Hypnotix removed, Celluloid/libmpv2 preserved; inventory subsequently showed no vulnerabilities found.
- SOC-006 configuration assessment: 62 → 66 passed, 90 → 87 failed, 38 → 37 N/A; score 40.789% → 43.137%. Scoped Linux Audit installed, local and Wazuh telemetry verified, mount-aware rule loader enabled and recovery tested without restarting auditd. Full reboot and original-login attribution remain pending.
- SOC-007 custom rule and detector verified: eight controlled checks, two live findings, original file mode and integrity restored, final detector inventory 32 (24 active, 8 inactive), four healthy containers, connected agent, zero lost audit events/backlog. See [Lab 10](10-custom-wazuh-detection-engineering.md). Three offered Linux package updates installed; read-only post-update checks passed and no reboot-required marker reported. Controlled reboot and post-reboot audit/detector checks pending.
- Firefox experienced repeat crashes; hardware acceleration disabled as a diagnostic measure. Stability not yet confirmed.

## Resume — SOC-008 Linux patch management and controlled reboot verification

1. Record package/version and backup/snapshot baseline; schedule a controlled reboot after verifying user approval and service startup safeguards. Confirm mounts, Docker, agent, audit rule/loader and the active custom detector; run a scoped detection regression only after health verification.
2. Continue incident-reporting practice and risk-based review of remaining SCA checks; resolve audit original-login attribution separately. Preserve local-only security boundaries and original configuration.
3. Verify the next 03:00 local backup while the host remains awake; monitor browser stability and retain screen locking. Avoid unnecessary restarts.
4. Build and restore-test Wazuh backups; add independent health monitoring, off-host backup copies and periodic restore verification. Plan Windows/AD endpoints only after backup and secure access design.
5. Preserve KVM guest creation/boot/storage validation and VM/OS recovery as separate pending milestones. Nginx Proxy Manager and IAM services are not yet deployed on this Linux host.

## Publication practice

Maintain the master roadmap and lab index at verified milestone boundaries. Preserve earlier lab notes and distinguish observed output from operator-reported or planned work. Publish sanitized text, configuration examples and evidence summaries only; no real network addresses, usernames, secrets, screenshots with unrelated personal information or credential-bearing exports. Use normal GitHub attribution and descriptive commit messages.
