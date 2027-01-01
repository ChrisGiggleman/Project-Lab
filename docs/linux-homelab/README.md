# Linux infrastructure and service monitoring lab

**Build period:** December 22, 2026 – January 1, 2027  
**Status:** Operational foundation, backup/recovery with unattended catch-up, Wazuh SIEM and SOC-001–005 verified; SOC-006 assessment and scoped Linux Audit telemetry/recovery verified; SOC-007 custom detection engineering and two live findings verified; SOC-008B patch management and controlled reboot accepted with exceptions; punctual backup and application recovery verified, MNT-003 read-only storage health and firmware assessment accepted with exceptions; detector-specific reboot regression and disaster recovery limitations remain open.

## Objective

I repurposed an older desktop as a dedicated Linux infrastructure platform to practice system administration, virtualization, container operations, service availability monitoring and incident response. The design separates operating system recovery from persistent application and VM data and uses repeatable configuration where possible.

## Architecture

```text
Linux Mint 22.3 XFCE (Intel Core i7-3820, 4 cores / 8 threads, 32 GB RAM)
├── OS disk (2 TB nominal, ext4)
├── BACKUPS (1 TB nominal) — Timeshift snapshots and verified application backups
├── TRAINING (500 GB nominal)
├── SCRATCH (500 GB nominal) — isolated recovery/retention test workspace
└── HOMELAB (2 TB nominal)
    ├── vms/ — libvirt storage pool
    ├── docker/engine/ — Docker data root
    ├── docker/containerd/ — containerd image/snapshot storage
    ├── docker-projects/ — Compose files and application data
    └── projects/ — future lab configurations

Docker bridge network
└── Uptime Kuma — loopback-only management interface
    ├── HTTP self-check
    ├── ICMP: host, gateway, external endpoint
    ├── DNS: local resolver, external resolver
    └── HTTPS outbound webhook → private Discord notification channel

Separate Wazuh Docker bridge network
├── Manager — local-only agent listener
├── Indexer — internal, no published port
└── Dashboard — loopback-only HTTPS
Native Linux agent → TLS-secured manager listener
```

## Evidence and results

| Area | Result | Evidence |
|---|---|---|
| Linux installation and storage | Verified | Five detected disks, four dedicated mounts, zero fstab errors, active swap |
| System recovery | Snapshot created | First RSYNC snapshot visible on dedicated backup disk; restore not tested |
| KVM/QEMU | Management foundation verified | Hardware support, system connection without sudo, active storage pool and GUI; guest boot pending |
| Docker/Compose | Verified | Image pull, container exit 0, Compose lifecycle, dedicated storage and service startup |
| Monitoring | Verified | Six monitors healthy after correcting monitor type |
| Notification delivery | Verified | Discord test, DOWN and UP notifications observed |
| Recovery | Verified | Monitor Up, HTTP 200, two minutes of monitored downtime, temporary container removed; monitor removal reported |
| Application disaster recovery | Verified | Restored SQLite integrity, nine monitor records, isolated container healthy; production unaffected during recovery |
| Backup automation and retention | Verified controlled, unattended and punctual | Eleven backup directories; original protected; Jan 1 03:00 workflow completed in 14 seconds; archive integrity verified |
| Unexpected restart recovery | Verified | Disk mounts, four healthy Docker containers, native agent connected |
| Wazuh SOC validation | Verified | Single native Linux endpoint; privileged command, failed authentication, benign-alert triage and three FIM lifecycle findings |
| Vulnerability management | Verified | Six detected yt-dlp findings reduced to zero observed after safe package removal and inventory reassessment |
| SCA and Linux Audit | Verified, scoped | Score 40.789% → 43.137%; local audit events and Wazuh findings, mount-aware loader and controlled recovery verified; loaded rule and auditd status persisted after controlled reboot; deliberate post-boot audit event not tested |
| SOC-007 custom detection | Verified, scoped | Eight controlled checks and two live findings; active scheduled Custom detector, original file baseline restored; detector-specific post-reboot regression pending |
| SOC-008B patch management and recovery | Accepted with exceptions | 12/12 approved package versions, 5/5 critical services, 4/4 data mounts and containers, 7/7 operator-reported application tests; 2,029 scanned packages, zero vulnerable reported |
| MNT-003 storage health and firmware assessment | Accepted with exceptions | 5/5 SMART passed, 24/24 retained prior self-test entries passed, 5/5 EXT4 clean, all five HDDs monitored, 13/13 final infrastructure criteria; firmware deferred |

## Build records

- [01 — Host installation and validation](01-host-installation.md)
- [02 — Storage and recovery](02-storage-and-recovery.md)
- [03 — KVM virtualization](03-kvm-virtualization.md)
- [04 — Docker infrastructure](04-docker-infrastructure.md)
- [05 — Uptime Kuma monitoring](05-uptime-kuma-monitoring.md)
- [06 — Discord alerting](06-discord-alerting.md)
- [07 — Incident response exercise](07-incident-response-exercise.md)
- [08 — Application backup, disaster recovery and retention](08-application-backup-and-recovery.md)
- [09 — Wazuh SIEM and controlled SOC validation](09-wazuh-siem-and-soc-validation.md)
- [10 — Custom Wazuh detection engineering (SOC-007)](10-custom-wazuh-detection-engineering.md)
- [11 — Enterprise Linux security patch management and infrastructure recovery (SOC-008B)](11-security-patch-management-and-recovery.md)
- [12 — Linux storage health, SMART and firmware assessment (MNT-003)](12-storage-health-smart-and-firmware-assessment.md)
- [Handoff and next steps](HANDOFF.md)
- [Sanitized dashboard screenshot evidence](../../screenshots/linux-wazuh/README.md)

Evidence is transcribed from terminal output and dashboard observations. Public notes omit actual LAN addressing, disk UUIDs, local usernames, webhook secrets, and raw desktop screenshots. The Windows IAM lab and earlier WSL2 projects remain separate. This is a personal training environment, not a production deployment.
