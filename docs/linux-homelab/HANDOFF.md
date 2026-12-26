# Linux homelab checkpoint — 2026-12-26

## Current status

This checkpoint preserves the Linux infrastructure track alongside the existing Windows IAM and earlier WSL2 tracks. See the [lab index](README.md) for evidence and architecture.

- Linux Mint host, four dedicated data mounts, swap and system health verified.
- Timeshift's first RSYNC system snapshot created; restore test pending.
- KVM management connection and dedicated VM pool verified; guest boot and missing-mount guard pending.
- Docker, containerd, Compose, dedicated roots and normal reboot behavior verified; simulated missing storage test pending.
- Uptime Kuma healthy, six permanent monitors configured, Discord test/DOWN/UP alerts verified.
- Temporary Nginx outage exercise accepted: two minutes of monitored downtime, 4 ms recovery response, HTTP 200 after recovery, temporary container removed. Monitor cleanup completed—reported.

## Resume at Step 28 — Application data backups

1. Establish application-consistent backup and restore testing for Uptime Kuma data; verify dedicated backup mount and permissions first.
2. Design secure access from the main workstation (do not expose management interfaces publicly); consider DHCP reservation and independent monitoring.
3. Verify KVM guest creation, boot and storage access before adding workload VMs. Evaluate Nginx Proxy Manager, Wazuh and IAM services in separate scoped milestones; none are deployed on this Linux host yet.

## Publication practice

Maintain the master roadmap and lab index at verified milestone boundaries. Preserve earlier lab notes and distinguish observed output from operator-reported or planned work. Publish sanitized text, configuration examples and evidence summaries only; no real network addresses, usernames, secrets, screenshots with unrelated personal information or credential-bearing exports. Use normal GitHub attribution and descriptive commit messages.
