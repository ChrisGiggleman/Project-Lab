# 05 — Uptime Kuma service monitoring

## Objective

Establish a lightweight availability-monitoring layer for the Linux host and supporting network services before adding security workloads.

## Deployment

Project directory: /srv/homelab/docker-projects/uptime-kuma. The Compose configuration is:

```yaml
name: homelab-uptime-kuma
services:
  uptime-kuma:
    image: louislam/uptime-kuma:2
    container_name: homelab-uptime-kuma
    restart: unless-stopped
    ports:
      - "127.0.0.1:3001:3001"
    volumes:
      - ./data:/app/data
```

```bash
sudo docker compose config
sudo docker compose up -d
sudo docker compose ps
sudo docker port homelab-uptime-kuma
sudo docker compose logs --tail=25 uptime-kuma
```

The container reported healthy; startup logs recorded Uptime Kuma 2.5.13. I initialized SQLite and created an administrator account locally. The dashboard remains bound to loopback. No router port forwarding or public management access was configured.

Persistent data lives on HOMELAB and survives container recreation; a host shutdown/restart confirmed the container and dashboard returned. The database is not included in Timeshift snapshots.

## Monitoring coverage

| Group | Monitor | Type | Target |
|---|---|---|---|
| Docker Services | Uptime Kuma - Internal | HTTP(s) | Container loopback:3001 |
| Homelab Servers | Homelab-Linux - Host | Ping | Host LAN address (omitted) |
| Network Infrastructure | Home Network - Gateway | Ping | Local gateway (omitted) |
| Network Infrastructure | Internet - Cloudflare | Ping | 1.1.1.1 |
| Network Infrastructure | DNS - Home Router | DNS A | example.com via local resolver |
| Network Infrastructure | DNS - Cloudflare | DNS A | example.com via 1.1.1.1 |

Interval: 60 seconds. Network monitors use three retries at 20-second intervals. Group status aggregates children.

## Diagnostic observation

Container-originated ping tests returned 3/3 replies for each endpoint with zero packet loss. Mean latency: host 0.071 ms, gateway 0.683 ms, external endpoint 21.275 ms.

Initial host/gateway monitors accidentally used HTTPS rather than ICMP. The host refused port 443 and the gateway presented a self-signed certificate. I corrected the monitor type to Ping, without installing an unnecessary HTTPS server or bypassing TLS validation. All six monitors then showed healthy. Historical percentages initially remained reduced due to the prior misconfiguration.

## Limitations

Ping only tests reachability; DNS tests a specific resolver/query; HTTP tests a specific application endpoint. Self-monitoring cannot report a full host shutdown or total connection loss. Independent monitoring on a second system and secure LAN management access remain planned. DHCP reservation should be considered before relying on the current host LAN address long term.
