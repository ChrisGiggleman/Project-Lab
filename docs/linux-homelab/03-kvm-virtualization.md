# 03 — KVM/QEMU virtualization foundation

## Objective

Build a local hypervisor management environment for Linux and future identity/security training VMs.

## Implementation and validation

```bash
ls -l /dev/kvm
lsmod | grep -E '^kvm'
sudo apt update
apt-cache policy qemu-system-x86 libvirt-daemon-system virt-manager ovmf
sudo apt install qemu-system-x86 qemu-utils libvirt-daemon-system libvirt-clients virt-manager ovmf
systemctl is-active libvirtd.socket
sudo virsh -c qemu:///system list --all
sudo virsh -c qemu:///system net-list --all
```

The KVM Intel kernel module and /dev/kvm were present. The installation completed with no package removals. Observed package versions: QEMU 8.2.2, libvirt 10.0.0, virt-manager 4.1.0, OVMF 2024.02. The socket was active even when libvirtd.service was idle; the hypervisor connection succeeded and the default NAT network was active with autostart.

I granted my local administrative account the libvirt and kvm group memberships and logged out and back in. This enables powerful hypervisor access and is appropriate only for a trusted administrative account.

```bash
sudo usermod -aG libvirt,kvm "$USER"
# After a new login session:
groups
virsh -c qemu:///system list --all
```

## Dedicated VM storage

```bash
sudo mkdir -p /srv/homelab/vms
findmnt -T /srv/homelab/vms
virsh -c qemu:///system pool-define-as homelab-vms dir --target /srv/homelab/vms
virsh -c qemu:///system pool-start homelab-vms
virsh -c qemu:///system pool-autostart homelab-vms
virsh -c qemu:///system pool-info homelab-vms
virsh -c qemu:///system pool-dumpxml homelab-vms
```

Verified: active, persistent, autostart enabled, 1.79 TiB capacity, target /srv/homelab/vms. Virtual Machine Manager independently displayed the active system connection and storage pool.

## Next acceptance gate

No guest VM has been created on this host yet. Before provisioning a guest, verify the HOMELAB mount, validate disk creation and QEMU access, and test guest boot and networking. The VM pool is configured for autostart; missing-drive protection for libvirt is not yet implemented or tested. Keep Windows IAM lab workloads separate unless an explicit isolation plan is implemented.
