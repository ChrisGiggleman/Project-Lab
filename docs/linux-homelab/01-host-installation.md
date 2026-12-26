# 01 — Host installation and validation

## Objective

Establish a stable Linux host before installing virtualization and container workloads.

## Build baseline

| Component | Configuration |
|---|---|
| Distribution | Linux Mint 22.3 XFCE |
| Observed kernel | 7.0.0-56-generic |
| CPU | Intel Core i7-3820, 4 physical cores / 8 logical threads, VT-x |
| Memory | 31 GiB reported usable |
| Graphics | NVIDIA GeForce GTX 660 OEM, Nouveau kernel driver |
| Displays | Two 1920 × 1080 displays at 60 Hz |
| Swap | 2 GiB file |

I configured UEFI boot and GRUB, retained the previous kernel as a recovery option, and verified the Linux boot after removing the obsolete Windows detection from the GRUB menu. I left unrelated UEFI entries alone to avoid unnecessary firmware changes.

## Verification commands

```bash
uname -r
lsblk -e 7 -o NAME,SIZE,FSTYPE,LABEL,MOUNTPOINTS
sudo findmnt --verify
systemctl --failed --no-pager
swapon --show
inxi -G
lscpu
free -h
```

All five drives were detected. The mount configuration returned zero parse errors and zero errors, with one informational warning for the regular-file swap source. Swap was active and both monitors worked with hardware-accelerated OpenGL (reported 4.5 compatibility profile). No usable Vulkan driver was reported. I retained Nouveau instead of introducing a legacy proprietary driver change on a working system.

## Troubleshooting: failed installation-media service

The only failed unit was `casper-md5check.service`. Its journal showed that it attempted to access a missing live-media checksum file under `/cdrom`. Because the system was already installed, I disabled the obsolete service and cleared its failure state rather than removing packages.

```bash
systemctl status casper-md5check.service --no-pager
journalctl -b -u casper-md5check.service --no-pager -n 30
sudo systemctl disable --now casper-md5check.service
sudo systemctl reset-failed casper-md5check.service
systemctl --failed --no-pager
```

**Result:** 0 loaded failed units. The terminal paste issue was also resolved by using Ctrl+Shift+V instead of Ctrl+V, which quotes the next character in the terminal.

## Limitations

The older CPU and mechanical disks constrain VM performance. For Godot on this machine, the Compatibility renderer is the starting point; actual application performance is not yet tested.
