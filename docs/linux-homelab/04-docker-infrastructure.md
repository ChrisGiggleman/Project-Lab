# 04 — Docker Engine and persistent storage

## Objective

Deploy Docker Engine natively on Linux while keeping both Docker and containerd persistent data on the dedicated workload disk.

## Package installation

I verified that no conflicting container packages or existing Docker repository were present, then configured Docker's signed Ubuntu Noble amd64 repository (Linux Mint's Ubuntu 24.04 base) using a dedicated keyring and Signed-By setting. The following packages were installed without removals:

```bash
sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
```

Observed versions: Engine/CLI 29.10.2, containerd 2.4.3, Compose 5.8.1, Buildx 0.39.1. These are the installed versions observed in this lab, not a claim about current release availability.

## Storage configuration

Before creating workloads, I stopped docker.service, docker.socket and containerd.service. I inspected existing directories and configuration, backed up containerd's config, and created the target directories on the mounted HOMELAB filesystem.

```bash
sudo install -d -m 0711 -o root -g root /srv/homelab/docker/engine
sudo install -d -m 0700 -o root -g root /srv/homelab/docker/containerd
```

Docker's /etc/docker/daemon.json:

```json
{
  "data-root": "/srv/homelab/docker/engine"
}
```

Targeted containerd /etc/containerd/config.toml settings (existing CRI setting preserved):

```toml
disabled_plugins = ["cri"]
root = "/srv/homelab/docker/containerd"
# Effective runtime state remains /run/containerd
```

Both settings were necessary because this fresh installation uses the containerd image store; moving Docker's data root alone would not relocate all persistent image content.

## Mount safeguards

The following service-specific systemd drop-ins were installed under /etc/systemd/system/docker.service.d/ and containerd.service.d/ respectively, named 10-homelab-storage.conf.

```ini
[Unit]
RequiresMountsFor=/srv/homelab/docker/engine
AssertPathIsMountPoint=/srv/homelab
```

For containerd, the RequiresMountsFor path is /srv/homelab/docker/containerd. I reloaded systemd, inspected the overrides and started containerd before Docker. The safeguard design prevents normal service startup against an unmounted workload path; a deliberate missing-drive test has not been performed.

## Verification

```bash
systemctl is-active docker.service containerd.service
sudo docker info --format '{{.DockerRootDir}}'
sudo docker info --format '{{.Driver}}'
sudo containerd config dump
sudo docker run --rm hello-world
```

Both services active; expected Docker root; overlayfs driver; containerd effective root and runtime state confirmed. Both persistent directories were initialized and grew after the image download. The hello-world container downloaded and executed successfully and was automatically removed.

I then ran a Compose project from /srv/homelab/docker-projects/compose-test:

```yaml
name: homelab-compose-test
services:
  hello:
    image: hello-world:latest
    restart: "no"
```

```bash
sudo docker compose config
sudo docker compose up
sudo docker compose ps -a
sudo docker compose down
```

Verified: project network created, container exited 0, cleanup removed container and network, retained image and Compose file. I use sudo for Docker administration instead of adding the account to the root-equivalent docker group.

## Restart test

After a normal host shutdown, the HOMELAB filesystem mounted automatically, Docker and containerd were active, and the persistent Uptime Kuma container restarted and reported healthy. No simulated drive failure, container backup or restore test has been performed.
