# Wazuh SOC evidence gallery

**December 26–28, 2026 | Authorized local Linux lab**

These screenshots are genuine captures of the Wazuh dashboard, cropped to relevant areas and irreversibly redacted where needed to remove endpoint identifiers, usernames, search fields and unrelated desktop content. The original images are retained privately. Values and event rows shown are unchanged. The screenshots are supporting evidence, not a complete event export or proof of comprehensive security.

Read the [SOC investigation and validation write-up](../../docs/linux-homelab/09-wazuh-siem-and-soc-validation.md) for source-log correlation, remediation, limitations and pending work.

## SOC-001

Authorized sudo command, Low finding.

[![Authorized sudo command, Low finding.](soc-001-sudo.webp)](soc-001-sudo.webp)

## SOC-002

High persistence-path finding; classified benign through CRON and package correlation.

[![High persistence-path finding; classified benign through CRON and package correlation.](soc-002-anacron.webp)](soc-002-anacron.webp)

## SOC-003

One controlled failed authentication, Low finding.

[![One controlled failed authentication, Low finding.](soc-003-authentication-failure.webp)](soc-003-authentication-failure.webp)

## SOC-004

Created, modified and deleted findings, Low/Medium/Medium.

[![Created, modified and deleted findings, Low/Medium/Medium.](soc-004-fim-lifecycle.webp)](soc-004-fim-lifecycle.webp)

## SOC-005 before

Six reported vulnerabilities in yt-dlp, five High and one Medium.

[![Six reported vulnerabilities in yt-dlp, five High and one Medium.](soc-005-vulnerabilities-before.webp)](soc-005-vulnerabilities-before.webp)

## SOC-005 after

Inventory displays no vulnerabilities found after removal and reassessment.

[![Inventory displays no vulnerabilities found after removal and reassessment.](soc-005-vulnerabilities-after.webp)](soc-005-vulnerabilities-after.webp)

## SOC-006 before

62 passed, 90 failed, 38 N/A; score 40.789%.

[![62 passed, 90 failed, 38 N/A; score 40.789%.](soc-006-sca-before.webp)](soc-006-sca-before.webp)

## SOC-006 after

66 passed, 87 failed, 37 N/A; score 43.137%.

[![66 passed, 87 failed, 37 N/A; score 43.137%.](soc-006-sca-after.webp)](soc-006-sca-after.webp)

## SOC-006C

One Medium auditd file permission/ACL finding for the controlled rule.

[![One Medium auditd file permission/ACL finding for the controlled rule.](soc-006-audit-permission.webp)](soc-006-audit-permission.webp)

## SOC-007 custom detection

See [Lab 10](../../docs/linux-homelab/10-custom-wazuh-detection-engineering.md) for the full validation matrix, source correlation, limitations, and cleanup. The following genuine screenshots have been cropped to result/configuration panels; raw log payloads and source document rows are intentionally omitted. No test-result values were altered.

Positive regression: 38 normalized fields, one rule evaluated and matched.

[![Positive regression: 38 normalized fields, one rule evaluated and matched.](soc-007-pt01.webp)](soc-007-pt01.webp)

Incorrect audit key: 38 fields, zero matches.

[![Incorrect audit key: 38 fields, zero matches.](soc-007-nt01.webp)](soc-007-nt01.webp)

Outside monitored directory: 38 fields, zero matches.

[![Outside monitored directory: 38 fields, zero matches.](soc-007-nt02.webp)](soc-007-nt02.webp)

Genuine file-open-for-append event: 38 fields, zero matches.

[![Genuine file-open-for-append event: 38 fields, zero matches.](soc-007-nt03.webp)](soc-007-nt03.webp)

Synthetic failed chmod: 38 fields, zero matches.

[![Synthetic failed chmod: 38 fields, zero matches.](soc-007-nt04.webp)](soc-007-nt04.webp)

Unrelated administrative sudo: 25 fields, zero matches.

[![Unrelated administrative sudo: 25 fields, zero matches.](soc-007-nt05.webp)](soc-007-nt05.webp)

Reviewed Test-to-Custom promotion: integration and rule added; settings update listed.

[![Reviewed Test-to-Custom promotion: integration and rule added; settings update listed.](soc-007-promotion.webp)](soc-007-promotion.webp)

Active custom detector with one Medium rule and one-minute interval.

[![Active custom detector with one Medium rule and one-minute interval.](soc-007-detector.webp)](soc-007-detector.webp)

Two live findings in Discover, initial test and authorized cleanup. Source rows cropped to avoid exposing identifiers.

[![Two live findings in Discover, initial test and authorized cleanup. Source rows cropped to avoid exposing identifiers.](soc-007-findings.webp)](soc-007-findings.webp)
