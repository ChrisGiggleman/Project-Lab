# Isolated container practice

Run locally on Windows in PowerShell 7 with Docker Desktop, Linux containers and Compose v2. Use the local desktop-linux named pipe. Remote contexts are unsupported. The kit requires access to Docker Desktop. It uses neither host networking nor a Docker socket mount. Review image acquisition locally before starting. Keep this lab separate from directory services.

## Inventory and deployment

From the repository root:

```powershell
$lab = './training/containers/Lab.ps1'
& $lab Inventory
& $lab Check
# After reviewing available resources and local ports
& $lab Start
& $lab Status
```

Inventory reads container names, images, port bindings, state, project names, volume names and live resource usage. Keep it local. Never post environment variables, full inspect output or volume contents. Check existing project names, resource ownership and listening ports before startup. Stop on conflicts. The kit uses pltraining, additive creation and no automatic recreation. Check parses the Compose model without starting services. The compose files use JSON syntax, a YAML subset.

On an 8 GB system start only linux and web (224 MiB combined container limits, excluding Docker overhead). Observe actual memory, WSL overhead and host responsiveness. The optional pair adds 896 MiB. Defer it under memory pressure. No Wazuh on this host.

| Endpoint | Address |
|---|---|
| Nginx origin | http://127.0.0.1:18080 |
| Proxy administration | http://127.0.0.1:18081 |
| Proxied HTTP | http://127.0.0.1:18082 |
| Monitor | http://127.0.0.1:13001 |

```powershell
& $lab Tools
& $lab Status
```

Complete the local first-run setup using unique private credentials. Keep public status pages and external notifications off. The proxy and monitor use Compose service DNS. Localhost inside either container points to itself. These containers share a dedicated bridge. It allows outbound connections by default. Loopback port binding limits published access but does not provide egress isolation. Use only synthetic data. Review image tags and pin reviewed digests before reuse outside this lab.

## Maintenance and recovery

For direct CLI exercises define this helper in the same shell after the wrapper establishes project ownership:

```powershell
function Invoke-PracticeCompose {
    docker --context desktop-linux compose -p pltraining --env-file ./training/containers/training.env -f ./training/containers/compose.yaml --profile tools @args
}
Invoke-PracticeCompose ps
```

The Linux shell runs as container root with a named practice volume at /work. No host directory is writable through that shell. Stop only the practice writer before making a copy. Use a unique tag each time. Backup creates a tar archive and checksum in a new named volume. RestoreTest verifies that checksum and extracts into another empty volume. It never replaces the original. These are on-engine rehearsal copies, not independent disaster recovery. The workflow excludes the proxy, certificates, monitoring database, vault and all pre-existing services.

```powershell
Invoke-PracticeCompose stop linux
& $lab Backup -Tag drill01
& $lab RestoreTest -Tag drill01
Invoke-PracticeCompose start linux
& $lab Stop
```

Stop retains all volumes and containers. To resume optional services use Tools after Start. Do not use prune, down -v, or cleanup commands against shared projects. A nonzero result requires inspection before retrying. Use a fresh tag after a partial copy.

## Vaultwarden

vaultwarden.compose.example.yaml is deliberately separate. Do not start it. Before a future disposable pilot select a reviewed release, provide an approved HTTPS origin with trusted certificates, verify TLS and WebSocket forwarding, and design owner-only bootstrap with signups closed. No admin token is embedded. Require protected backups covering database consistency, attachments, configuration and keys plus an isolated restore test. Do not put real passwords in a training vault. Keep it separate from this practice network.

References: [Nginx Proxy Manager](https://nginxproxymanager.com/setup/), [Uptime Kuma](https://github.com/louislam/uptime-kuma), [Vaultwarden](https://github.com/dani-garcia/vaultwarden).
