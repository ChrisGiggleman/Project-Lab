# 06 — Discord webhook alerting

## Objective

Deliver automated availability alerts to a private notification channel with minimal additional infrastructure.

## Implementation

I created a private operational Discord server, a dedicated uptime-alerts text channel, and a webhook named Uptime Kuma. In Uptime Kuma's notification settings, I selected Discord, provided the webhook URL directly, set the friendly name to Discord - Homelab Alerts, sent a test and saved the notification. All six individual monitors were assigned the notification; parent groups were left without notifications to avoid duplicates.

The webhook sends messages over outbound HTTPS. No additional inbound firewall port, public dashboard, or bot process was required. The webhook URL is a bearer secret: it is deliberately absent from this repository, screenshots and configuration examples. Revoke and recreate it if exposed.

## Acceptance evidence

| Test | Result |
|---|---|
| Test message delivered to channel | Verified by screenshot |
| Six individual monitors assigned | Completed—reported |
| Controlled DOWN alert | Verified by screenshot |
| Controlled UP alert | Verified by screenshot (07:33:52 EST; two minutes of monitored downtime) |

The notification provider is a separate external dependency. If the host loses outbound internet connectivity entirely, it cannot deliver a Discord alert until connectivity is restored; an independently hosted monitor is a future improvement. Delivery to a channel does not by itself guarantee a device push notification; Discord client preferences also matter.
