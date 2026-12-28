# Linux homelab checkpoint — 2026-12-28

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
