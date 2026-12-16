# Project-Lab | Practice desk

Two offline labs work without servers or an account. Start at the repository root in PowerShell 7. Use a fresh shell for each practice session. The tests use a disposable directory in memory. They never run Docker or touch Active Directory.

```powershell
./training/Test-Training.ps1
Import-Module ./training/iam/Lifecycle.psm1
$d = New-LabDirectory
Get-LabReport $d Roster
./training/soc/Timeline.ps1 -CountBy Source
```

Pick a [ticket](tickets.md) before consulting the [separate solution guide](solutions.md). Record the ticket, hypothesis, method, sanitized evidence, validation and remaining uncertainty. Use fictional details only. Do not commit live reports.

| Track | Start | Boundary |
|---|---|---|
| IAM | IAM-101 to 106 | Synthetic identities in process memory |
| SOC | SOC-201 to 204 | Normalized CSV and PowerShell filters |
| Linux | LIN-301 to 303 | [Local container kit](containers/README.md), base profile |
| Docker | DOC-401 to 403 | Base profile and disposable practice volume |
| Nginx and reverse proxy | WEB-501 to 503 | Base web and optional tools |
| Uptime Kuma | MON-601 to 603 | Optional tools and synthetic web endpoint |
| Wazuh | [Pilot design](soc/README.md) | Configuration review only |
| Vaultwarden | [Preparation](containers/README.md#vaultwarden) | Disabled example, no real vault |

## Identity command reference

`New-LabDirectory` loads people and permission paths. Assign a fresh instance to reset. Changes are never saved to disk. Use one shared directory only within a ticket. Arguments to Invoke-LabChange include the directory, action and mandatory synthetic ticket number. Use -WhatIf to validate without applying. Use -Confirm for a prompt when applying.

| Action | Input |
|---|---|
| Join | -Id, -Name, -Team |
| Bulk | -Rows from Import-Csv with Id,Name,Team |
| Transfer | -Id and new -Team. Replaces prior memberships |
| Grant / Revoke | -Id and -Group |
| Disable | -Id. Clears memberships and retains a disabled record |

Example with a throwaway preview:

```powershell
Invoke-LabChange $d Join -Id E999 -Name 'Example Person' -Team HR -Ticket IAM-999 -WhatIf
Get-LabReport $d Review
```

Teams are Finance, HR and Support. Each receives its team Read group. Finance-Edit also requires owner approval. The tool enforces team membership eligibility. You verify authorization evidence. Inactive uses a fixed 2026-12-16 reference and inclusive 90-day cutoff by default. Empty activity dates require independent review. Files shows each allow path separately, capped by share and NTFS permissions. It models no deny ACEs, group nesting, inheritance or alternate tokens. Check every path before concluding what a user could access. This is a decision simulator, never a live access check.

## Event analysis

Use Timeline.ps1 with -Computer, -Event, -Source, -Actor, -From, -Until or -CountBy. Times use UTC. Evidence is intentionally incomplete. Separate observation from explanation and state what evidence would change your decision.

The [validation script](Test-Training.ps1) exercises the offline modules, checks configuration structure and simulates Docker CLI calls. Live container deployment and Wazuh ingestion remain unverified.
