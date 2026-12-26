# 07 — Controlled application outage and recovery

**Date:** December 26, 2026  
**Scenario:** Availability incident in a disposable web service; no attack or production system involved.

## Objective

Validate the detection-to-notification workflow without interrupting permanent infrastructure. Document the failure signal, observed impact, recovery and limitations.

## Test setup

```bash
sudo docker run -d --name homelab-alert-test \
  --network homelab-uptime-kuma_default nginx:alpine
sudo docker ps
sudo docker exec homelab-uptime-kuma curl -I http://homelab-alert-test
```

The temporary Nginx service (observed version 1.31.11) returned HTTP 200. It had no published host port. I created an HTTP monitor named LAB - Controlled Outage Test in Docker Services with 20-second interval, one retry and 20-second retry interval, and enabled Discord notifications. Baseline monitor green (100%) was reported.

## Failure injection and detection

```bash
sudo docker stop homelab-alert-test
```

The dashboard changed to Down and the Docker Services parent reflected the child failure, while the six permanent monitors remained green. A Discord notification arrived at 07:31:52 EST (observed alert timestamp) identifying the service and `EHOSTUNREACH` on TCP port 80. The internal IP has been omitted. The exact moment of failure injection was not recorded, so I cannot calculate measured detection latency or downtime.

## Recovery

The recovery procedure was to start the same container and verify HTTP access from Uptime Kuma:

```bash
sudo docker start homelab-alert-test
sudo docker exec homelab-uptime-kuma curl -I http://homelab-alert-test
```

The monitor returning to green was reported. A post-recovery command transcript and Discord UP notification have not yet been provided.

| Acceptance gate | Status |
|---|---|
| Test application deployed; HTTP 200 | Verified |
| Baseline monitor green | Completed—reported |
| Outage detected; group status reflects failure | Verified |
| Discord DOWN message | Verified |
| Other permanent monitors stayed green | Verified at outage observation |
| Recovered monitor green | Completed—reported |
| HTTP 200 after recovery and Discord UP message | Pending verification |
| Temporary monitor/container removed | Pending |

## Lessons learned

Availability monitoring distinguishes application failure from host and network failure. An aggregate group can show Down even when unrelated services remain healthy. Retain per-monitor evidence for diagnosis and disable redundant group notifications. This tests detection, notification and operator-driven recovery, not automated remediation or malicious activity detection.

## Cleanup (pending)

After verifying recovery, delete or pause and then delete only the temporary monitor before removing the test container, to avoid a misleading second outage alert. Remove only the named test container; retain the reusable Nginx image. Confirm six permanent monitors and one persistent container remain.
