# 08 — Application backup, disaster recovery and retention

**Date:** 2026-12-26  
**Status:** Controlled backup, restoration, automation and retention tests verified; unattended missed-calendar catch-up verified on 2026-12-27. Execution at the intended 03:00 without suspend remains pending.

## Objective

Protect Uptime Kuma's persistent SQLite application data and deployment information against loss of the workload disk. Prove recoverability independently of the running service, then automate backups with explicit failure handling and retention controls.

## Architecture

```text
Dedicated HOMELAB filesystem
  Docker Engine / Compose → Uptime Kuma (loopback-only)
  Bind-mounted application data → /app/data
           │ graceful stop → archive → restart
           ▼
Dedicated BACKUPS filesystem (ext4, root-only)
  UTC timestamped backup directory
    uptime-kuma-data.tar.gz
    SHA256SUMS
    deployment/
      compose.yaml
      image-info.txt
      SHA256SUMS
           │ verified restore
           ▼
Dedicated SCRATCH filesystem
  Disposable recovery container, no external network or published ports
```

Systemd daily timer → oneshot service → backup script → retention script after successful verification. A separate pre-retention script copy supports rollback. Timeshift OS snapshots are separate from these application backups.

## Implementation summary

- Verified the dedicated backup mount, filesystem and root-owned 0700 directories; captured filesystem UUIDs locally rather than relying on mutable device names.
- Inspected the container's bind mount and Compose project; used a controlled shutdown before archiving SQLite data. Restarted the original container and verified healthy status, database reconnection and HTTP response (302 redirect).
- Preserved Compose configuration and original image identity (reference, ID and available repository digests); checksum manifests verify the archive and deployment files separately. No image binary is archived.
- Installed root-only Bash backup and retention scripts. The backup script validates mounts and UUIDs, the source bind mount, container health and Compose configuration; uses an exclusive lock; stages incomplete archives separately; attempts emergency restart on failure; verifies the recovered service and checksums before publishing the timestamped directory.
- Installed and tested a systemd oneshot service with Docker/mount dependencies and journal logging. Enabled a persistent daily timer at 03:00 local time, without waking the computer.
- Retention runs only after a successful backup. Keep the three newest verified backups, protect the initial restore-tested copy, and consider other verified backups older than 30 days. Preserve incomplete, corrupted or unexpected-content directories. The apply mode requires the new verified backup and inherited lock.

## Verification evidence (sanitized)

| Test | Observed result |
|---|---|
| Manual application backup | Archive readable, SHA-256 manifest OK; original SQLite closed gracefully |
| Deployment files | Compose validation and both deployment file checksums passed |
| Restore extraction | 472 KiB SQLite file; 492 KiB restored data |
| Isolated application boot | Same locally available image; network mode none; no published port; restored container healthy after about six seconds |
| Application and database | Database opened; internal HTTP 302; SQLite integrity check PASS; nine monitor records recovered |
| Production isolation and cleanup | Original container healthy throughout restore; disposable container and extracted files removed |
| Permanent script and systemd service | Verified archive/manifests and healthy container; service result success, exit 0; observed run about 12 seconds |
| Integrated retention | Five verified real backups, zero removed; protected initial copy preserved |
| Lock contention | Deliberate simultaneous attempt rejected, journal recorded failure; production start time and backup inventory unchanged; intentional failed state reset |
| Synthetic expiry test | Eight disposable directories: one eligible expired copy removed; seven retained (minimum inventory, protected, corrupt, unexpected contents, incomplete); live inventory and production script unchanged; no production restart; fixtures cleaned up |
| First unattended run (Dec 27) | Scheduled 03:00; host suspended; timer triggered at 06:21:30 on resume, completed 06:21:59; 312 KiB backup directory, six verified backups, zero expired copies removed; all three manifests' file checks passed again on independent review |

## Troubleshooting and lessons

- A non-root filesystem lookup initially returned no information for a root-only directory; elevated lookup confirmed the correct mount.
- A transient browser socket disconnect during the controlled restart resolved after reconnection. The Docker stop flag was changed from deprecated `--time` to `--timeout`.
- Integration initially stopped silently because a check expected the command on the exact last line, including trailing blanks. Inspecting the journal revealed retention had not run despite backup success. Corrected the check to use the last non-empty line and preserved a rollback copy; reran the combined workflow.
- A retention preview lists age-eligible candidates; the actual apply stage performs additional content checks, so a candidate with unexpected files was correctly preserved. Preview is not a guarantee of deletion.

## December 27 — Schedule investigation and recovery

- The host entered deep suspend on December 26 at 15:31:36 and resumed on December 27 at 06:21:30 (local EST). The backup timer and journal recorded the same wake time as the unattended backup start; no evidence of a 03:00 execution. The persistent timer has wake disabled, so it did not wake the sleeping workstation.
- Graceful application stop, archive, restart, health check, checksums and retention all completed successfully. After a subsequent unexpected host restart, five disks/mounts were present, Docker and all four containers (including Wazuh) healthy, native agent connected. Latest backup independently rechecked: archive, Compose and image-info checksums OK.
- A separate five-hour boot timestamp discrepancy was consistent with RTC holding UTC while configured as local. Corrected RTC mode to UTC, verified NTP synchronization, America/New_York timezone and UTC in /etc/adjtime. Reboot testing after this clock correction is pending.
- XFCE Power Manager 4.18.3 screenshot confirmed system inactivity sleep set to Never (configuration value 14). Monitor power saving and locking can be maintained independently. Confirm continuous uptime and the next 03:00 execution; no new sleep episode has yet been tested. Firefox hardware acceleration was disabled separately during browser crash troubleshooting; stability is still being observed.

## Operator verification

Read-only commands on the lab host:
```bash
systemctl list-timers --all homelab-uptime-kuma-backup.timer --no-pager
sudo journalctl -u homelab-uptime-kuma-backup.service --since "today" --no-pager
sudo systemctl show homelab-uptime-kuma-backup.service -p Result -p ExecMainStatus
sudo docker inspect homelab-uptime-kuma --format 'Status: {{.State.Status}} | Health: {{.State.Health.Status}}'
```

Review the timestamp and complete journal sequence for an actual timer-triggered backup; a prior manual success is not evidence of calendar execution. A oneshot service being inactive after successful completion is normal.

## Security boundaries and limitations

- Public record excludes actual filesystem UUIDs, real addresses, user identifiers, raw application archives, configuration exports, credentials, webhook data and image hashes. All artifacts remain local.
- Local backups on a second physical disk do not protect against whole-host loss, theft or compromised root access. Off-host/offsite copies and independent failure alerts remain future work.
- Database integrity and count were verified; individual restored monitor settings, authenticated recovery dashboard access and external notification delivery were not tested in the isolated clone.
- Recovery used an image already present locally; offline recovery of the image itself, Timeshift OS restoration, VM backups, missing-drive fault injection and periodic restore testing remain pending.
- The first unattended catch-up execution is verified; punctual execution during an unsuspended night remains pending. No automated deletion of real backups was exercised; deletion was verified with synthetic fixtures only.

## Next step

Verify the next 03:00 run with the host awake, add off-host copies and independent backup failure alerts. Continue separate [Wazuh deployment and SOC validation](09-wazuh-siem-and-soc-validation.md) and staged secure management/KVM guest validation.

[Back to Linux homelab index](README.md)
