# Security operations

Use Timeline.ps1 with events.csv first. The timestamps are UTC and the upper time bound is exclusive. No agent, network, privileges or actual Windows logs are required. Actor names and hosts are fictional. The fixture is a normalized export, not a Wazuh alert stream.

```powershell
./training/soc/Timeline.ps1 -Source Security
./training/soc/Timeline.ps1 -From '2026-12-16T08:00:00Z' -Until '2026-12-16T09:00:00Z' -CountBy Host
```

## Future Wazuh pilot

pilot.json is a planning manifest for maintainers. Wazuh does not parse it. No infrastructure is provisioned by this directory. The XML files are selective input examples for disposable agents. Do not replace an existing ossec.conf or duplicate its default readers.

1. Reserve a dedicated Linux VM with one isolated lab interface. Require 4 cores, 8 GiB of guest RAM and 50 GiB minimum free storage plus OS, growth and backup space. Budget at least 4 GiB additional available RAM and commit headroom after existing workloads are running. Defer if either is insufficient.
2. After separate approval, stage a verified upstream v5.0.0 single-node bundle and corresponding images through a controlled offline transfer. Recheck the release and its prerequisites first. Reserve a unique lab IP and resolve the placeholder manager name locally. Generate the proper certificates including the agent-facing SAN. Keep private material, one-use enrollment tokens and rotated unique passwords outside Git. Do not launch upstream default port bindings or default accounts.
3. Review the rendered Compose model. Bind the dashboard only to Linux loopback for local console use. Publish agent TCP 1514 only on the isolated lab interface, restricted to one enrolled test source. Keep the API, indexer and cluster ports private. Do not expose enrollment services unless separately approved. Disable active response on both manager and agents. Verify no response actions are configured.
4. On a disposable Windows test agent reconcile windows.xml readers with the default readers. Preserve existing security coverage. For a separate Linux guest use linux.xml only when auth.log exists and rsyslog populates it. On journald-only systems inspect the default reader instead. Do not install agents in these practice containers. Review privacy before collecting real events.
5. Check clock alignment, connectivity, a benign owner-generated event, its original event time and one indexed record without duplication. Review ingestion rate and CPU/RAM for 30 minutes. Set and verify seven-day pilot retention before expansion. Stop if time drifts, an IAM service degrades or disk usage exceeds the agreed reserve.
6. Roll back via the approved change record. Stop collection, restore original agent configuration and firewall rules, revoke pilot enrollment and stop the pilot stack. Retain protected volumes and audit evidence. Do not discard data as a cleanup step.

References: [upstream deployment](https://documentation.wazuh.com/current/deployment-options/docker/wazuh-container.html) and [agent log sources](https://documentation.wazuh.com/current/user-manual/capabilities/log-data-collection/configuring-log-collection/configuration.html).
