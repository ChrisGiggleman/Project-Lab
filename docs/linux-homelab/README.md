# Linux infrastructure and service monitoring lab

**Build period:** December 22–26, 2026  
**Status:** Operational foundation, controlled incident exercise and application backup/recovery tests verified; first scheduled backup pending.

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
| Backup automation and retention | Verified controlled tests | Five verified backups; contention and disposable expiry tests passed; daily timer active, first scheduled execution pending |

## Build records

- [01 — Host installation and validation](01-host-installation.md)
- [02 — Storage and recovery](02-storage-and-recovery.md)
- [03 — KVM virtualization](03-kvm-virtualization.md)
- [04 — Docker infrastructure](04-docker-infrastructure.md)
- [05 — Uptime Kuma monitoring](05-uptime-kuma-monitoring.md)
- [06 — Discord alerting](06-discord-alerting.md)
- [07 — Incident response exercise](07-incident-response-exercise.md)
- [08 — Application backup, disaster recovery and retention](08-application-backup-and-recovery.md)
- [Handoff and next steps](HANDOFF.md)

Evidence is transcribed from terminal output and dashboard observations. Public notes omit actual LAN addressing, disk UUIDs, local usernames, webhook secrets, and raw desktop screenshots. The Windows IAM lab and earlier WSL2 projects remain separate. This is a personal training environment, not a production deployment.
