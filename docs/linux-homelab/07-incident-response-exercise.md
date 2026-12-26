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

The dashboard changed to Down and the Docker Services parent reflected the child failure, while the six permanent monitors remained green. A Discord notification arrived at 07:31:52 EST (observed alert timestamp) identifying the service and `EHOSTUNREACH` on TCP port 80. The internal IP has been omitted. The exact moment of failure injection was not recorded, so detection latency cannot be calculated. The recovery alert reported two minutes of monitored downtime (07:31:52–07:33:52 EST); this is the observed alert-to-alert interval, not an independent measurement of actual outage duration.

## Recovery

The recovery procedure was to start the same container and verify HTTP access from Uptime Kuma:

```bash
sudo docker start homelab-alert-test
sudo docker exec homelab-uptime-kuma curl -I http://homelab-alert-test
```

The dashboard and Discord recovery notification subsequently showed the service Up at 07:33:52 EST, with 4 ms response time. An independent post-recovery HTTP check returned 200 OK from Nginx 1.31.11.

| Acceptance gate | Status |
|---|---|
| Test application deployed; HTTP 200 | Verified |
| Baseline monitor green | Completed—reported |
| Outage detected; group status reflects failure | Verified |
| Discord DOWN message | Verified |
| Other permanent monitors stayed green | Verified at outage observation |
| Recovered monitor green | Verified by screenshot |
| HTTP 200 after recovery and Discord UP message | Verified |
| Temporary monitor removed | Completed—reported |
| Temporary container removed and remaining service health | Verified |

## Lessons learned

Availability monitoring distinguishes application failure from host and network failure. An aggregate group can show Down even when unrelated services remain healthy. Retain per-monitor evidence for diagnosis and disable redundant group notifications. This tests detection, notification and operator-driven recovery, not automated remediation or malicious activity detection.

## Cleanup and final acceptance

I removed the temporary monitor (reported) and stopped and removed only the named test container. The final `docker ps -a` output showed only homelab-uptime-kuma, running and healthy, with its localhost-only port binding unchanged. Docker and containerd both reported active. No permanent service was removed. Six permanent monitors are intended to remain; a separate post-cleanup dashboard screenshot was not supplied.

```bash
sudo docker stop homelab-alert-test
sudo docker rm homelab-alert-test
sudo docker ps -a
systemctl is-active docker.service containerd.service
```

**Result:** Incident detection, alert delivery, operator-driven recovery and container cleanup verified. The temporary monitor cleanup was reported. This closes the controlled availability exercise.
