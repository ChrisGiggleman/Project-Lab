# 02 — Storage layout and system recovery

## Objective

Separate the OS, persistent lab workloads, training content, temporary experiments and system recovery to reduce operational coupling.

| Filesystem | Mount | Nominal capacity |
|---|---|---|
| OS (ext4) | / | 2 TB |
| EFI (vfat) | /boot/efi | 512 MiB partition |
| TRAINING (ext4) | /srv/media | 500 GB |
| SCRATCH (ext4) | /srv/scratch | 500 GB |
| BACKUPS (ext4) | /srv/backups | 1 TB |
| HOMELAB (ext4) | /srv/homelab | 2 TB |

The data mounts use persistent filesystem identification in fstab rather than assuming Linux device letters remain unchanged. HOMELAB uses defaults,nofail so a missing secondary drive does not have to prevent ordinary host boot. Workload startup needs a separate mount safeguard.

```bash
sudo findmnt --verify
findmnt /srv/homelab
df -h / /srv/homelab /srv/backups
swapon --show
```

Verified after boot: all four dedicated mounts online; zero fstab errors; 2 GiB swap active. At initial validation, the HOMELAB filesystem had approximately 1.8 TiB available.

## Timeshift configuration

I selected RSYNC snapshots because the root filesystem is ext4. The destination was corrected from the training disk to BACKUPS. Retention is three daily and two weekly snapshots; hourly, monthly and boot snapshots are disabled. Both user home directories and the contents of the four dedicated /srv mounts are excluded. Example filter patterns:

```text
/home/<local-user>/**
/root/**
/srv/homelab/**
/srv/backups/**
/srv/media/**
/srv/scratch/**
```

The first attempt closed the progress window unexpectedly. A subsequent attempt completed and the Timeshift dashboard showed one snapshot on the correct backup filesystem on December 24. Approximately 8.5 GB of displayed free space was consumed.

## Recovery boundaries

Timeshift is an OS rollback mechanism, not a substitute for separate application/VM backups or an off-host copy. Restoration has not been tested. Future work: establish application-consistent SQLite backup, VM backup strategy, off-host copies and a restore drill. Workload data is deliberately excluded from OS snapshots.
