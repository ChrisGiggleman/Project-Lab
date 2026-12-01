# klist.exe — Kerberos Ticket Quick Reference

**Use:** Windows 11 / Windows Server Active Directory authentication troubleshooting. **Last reviewed:** 2026-12-01.  
**Official documentation:** https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/klist

## What it does
`klist.exe` is a built-in Windows command to list or manage Kerberos tickets associated with a logon session. A **Ticket Granting Ticket (TGT)** for `krbtgt/CORP.IAMLAB.TEST` lets a signed-in domain identity request service tickets. A **service ticket**, e.g. `cifs/IAM-FS01.corp.iamlab.test`, is presented when authenticating to that service. A ticket is authentication evidence, **not** permission to read/write everything; SMB/NTFS ACLs still authorize access.

## Copy-ready commands

| Command | Purpose | Notes |
|---|---|---|
| `whoami` | Confirm signed-in account | Do this first |
| `whoami /groups` | Inspect current Windows logon token | Nested group/privilege diagnosis |
| `klist.exe` | List cached TGT and service tickets | Default = current logon session |
| `klist.exe tickets` | Explicit ticket listing | Equivalent useful view |
| `klist.exe tgt` | Inspect current session's TGT | Shows realm, flags, lifetime, key metadata |
| `klist.exe sessions` | List logon sessions | May require elevated permission |
| `klist.exe get cifs/IAM-FS01.corp.iamlab.test` | Request service ticket for SPN | Tests ticket issuance; doesn't test file permission |
| `klist.exe \| Select-String 'cifs/IAM-FS01' -Context 1,8` | Show file server ticket metadata | Run in PowerShell |
| `klist.exe purge` | Clear tickets for current/targeted session | Disruptive; do not use as routine check |
| `klist.exe /?` | Display tool help | See supported syntax |

### Lab verification (normal **64-bit**, non-elevated PowerShell, signed in as a test employee)
```powershell
[Environment]::Is64BitProcess
whoami
klist.exe tgt
Resolve-DnsName IAM-FS01.corp.iamlab.test -Type A
Get-ChildItem '\\IAM-FS01.corp.iamlab.test\IT' -ErrorAction Stop
klist.exe | Select-String 'cifs/IAM-FS01' -Context 1,8
```
For the Finance employee, use `\\IAM-FS01.corp.iamlab.test\Finance` instead. Verify the `Client:` is the intended account and `Server:` is `cifs/IAM-FS01.corp.iamlab.test`. Run under the *employee's* session, not an elevated administrator session.

### Read the ticket metadata
- **Client**: requesting user, e.g. `alex.morgan @ CORP.IAMLAB.TEST`.
- **Server**: `krbtgt/...` for a TGT; `cifs/IAM-FS01...` for an SMB service ticket; `ldap/IAM-DC01...` for directory service.
- **Kdc Called**: domain controller issuing or contacted for a ticket.
- **KerbTicket Encryption Type / Session Key Type**: ticket and session-key algorithms; in this lab, observed AES-256-CTS-HMAC-SHA1-96. Check each separately.
- **Start Time / End Time / Renew Time**: ticket validity and maximum renewal window; do not assume fixed lifetimes for all environments.
- **Flags**: may show forwardable, renewable, initial, pre_authent and others; flags describe ticket properties.

## Troubleshooting decision path
1. Confirm `whoami`, `$env:LOGONSERVER`, `whoami /groups`. A new domain-group membership may require a fresh sign-in to update the Windows access token.
2. Check time and name resolution: `w32tm /query /status`, `Resolve-DnsName IAM-FS01.corp.iamlab.test`.
3. Check `klist.exe tgt`; inspect cache for `cifs/IAM-FS01` *after* actually accessing the share using its FQDN.
4. If a TGT exists but there is no CIFS ticket, inspect SPNs (`setspn -L IAM-FS01` with appropriate permissions), DNS, KDC connectivity, service name used and ticket acquisition. **A missing CIFS ticket is not proof of NTLM.**
5. If a CIFS ticket is present but access is denied, inspect `whoami /groups`, group nesting and both SMB share and NTFS ACLs. Authentication and authorization are separate.
6. If `Get-SmbConnection` returns `Access is denied` for a standard user, do not grant local administrator just to retrieve its management data. Use actual file operations, `klist` and authorized server-side diagnostics.
7. If `klist` is unrecognized in 32-bit PowerShell, launch normal 64-bit PowerShell and run `Get-Command klist.exe`. The lab encountered this mismatch.

## Careful with purge
`klist.exe purge` deletes cached tickets from the targeted logon session; fresh tickets may be requested afterward. It may interrupt access temporarily. **It does not rebuild an existing Windows logon token or guarantee that existing SMB sessions are reset.** Prefer sign out/sign in when testing new group memberships. Avoid purging tickets for SYSTEM or other users except as part of an approved, scoped diagnosis.

## Evidence from our IAM lab (sanitized)
- **Observed screenshot, 2026-12-01:** Alex on domain-joined IAM-CL01 authenticated as `CORP\alex.morgan`, displayed AES-256 `krbtgt` and `ldap/IAM-DC01` tickets; after authorized read/write to the FQDN-based IT share, the cache included `cifs/IAM-FS01.corp.iamlab.test` issued by IAM-DC01. Cross-department Finance directory listing and file creation were denied.
- **Observed screenshot, 2026-12-01:** Jordan signed into IAM-CL01, showed Finance security group token and AES-256 `krbtgt` tickets.
- **User-reported, 2026-12-01:** Jordan's final Finance-allow / IT-deny integration tests all passed. Detailed output from those final operations was not separately supplied; track as *completed—reported*, not independently screenshot-verified.
- **Observed limitation:** `Get-SmbConnection` returned Error 5 from Alex's non-administrative session even while SMB file access succeeded. The query error remains unresolved and is not evidence that SMB is broken.
- **Do not publish raw ticket hex dumps, passwords, session keys, or private credential exports** in this repository.

## Related study
- [Lab 05 — SMB resource authorization](../iam/05-file-server-rbac-plan.md)
- [Lab 06 — Domain workstation and integrated Kerberos](../iam/06-workstation-deployment.md)
- [Microsoft Learn klist](https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/klist)
