# Linux homelab checkpoint — 2026-12-26

## Current status

This checkpoint preserves the Linux infrastructure track alongside the existing Windows IAM and earlier WSL2 tracks. See the [lab index](README.md) for evidence and architecture.

- Linux Mint host, four dedicated data mounts, swap and system health verified.
- Timeshift's first RSYNC system snapshot created; restore test pending.
- KVM management connection and dedicated VM pool verified; guest boot and missing-mount guard pending.
- Docker, containerd, Compose, dedicated roots and normal reboot behavior verified; simulated missing storage test pending.
- Uptime Kuma healthy, six permanent monitors configured, Discord test/DOWN/UP alerts verified.
- Temporary Nginx outage exercise accepted: two minutes of monitored downtime, 4 ms recovery response, HTTP 200 after recovery, temporary container removed. Monitor cleanup completed—reported.

- Uptime Kuma application backup, deployment metadata, isolated same-image recovery and SQLite integrity verified; nine monitor records recovered. Five verified real backups; lock contention and synthetic expiry tests passed. See [Lab 08](08-application-backup-and-recovery.md).
- Daily timer enabled for 03:00 local time; first calendar-triggered run pending. Retention protects the initial recovery-tested copy and at least three verified copies; no real backup deleted.

## Resume after Step 28 — Operational verification and next scope

1. Verify the first calendar-triggered backup on December 27, 2026; check timer history, complete journal sequence and production health. Avoid unnecessary manual restarts.
2. Begin read-only Wazuh single-node feasibility and isolation assessment while waiting. Confirm CPU, memory, storage, Docker, kernel prerequisite and port conflicts before selecting a deployment; do not expose management interfaces or enroll agents yet.
3. Preserve secure access design from the main workstation (consider DHCP reservation and independent monitoring) and KVM guest creation/boot/storage validation as separate pending milestones. Evaluate Nginx Proxy Manager and IAM services separately; none are deployed on this Linux host yet.
4. Future backup improvements: off-host copy, independent failure notification, periodic restore verification, VM and OS recovery tests.

## Publication practice

Maintain the master roadmap and lab index at verified milestone boundaries. Preserve earlier lab notes and distinguish observed output from operator-reported or planned work. Publish sanitized text, configuration examples and evidence summaries only; no real network addresses, usernames, secrets, screenshots with unrelated personal information or credential-bearing exports. Use normal GitHub attribution and descriptive commit messages.
