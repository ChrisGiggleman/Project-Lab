# Lab 06 — Enterprise Windows Workstation

**Checkpoint: 2026-12-01 — deployment, domain trust and OU verified; Alex integrated Kerberos and effective access verified; Jordan domain TGT verified and final share checks user-reported passed.** Group Policy remains pending.

## Objective and scope
Deploy an isolated Windows client for workforce IAM, endpoint security, role-based access and Group Policy exercises. Use fictional lab users only.

## Verified environment
- IAM-CL01: Windows 11 Enterprise Evaluation, build 26300, 2 logical processors, 4 GB RAM, local LabAdmin account.
- VM configuration stored on secondary SSD at D:\Virtual Machines\IAM-CL01; 80 GB split disk selected in wizard (final disk size not independently rechecked).
- UEFI, TPM present/ready/enabled; Secure Boot initially False, then True after enabling it in powered-off VM settings. Before the change BitLocker reported FullyDecrypted, Off, 0%. BitLocker deployment remains future work.
- VMnet1 host-only subnet 192.168.191.0/24; DHCP range .128–.254 observed in Virtual Network Editor. Workstation Ethernet0 static 192.168.191.20/24, DNS 192.168.191.10, no gateway; ipconfig reported Preferred and DHCP disabled.
- DNS A record and LDAP SRV record correctly resolved to IAM-DC01. TCP 88 and 389 to DC and TCP 445 to IAM-FS01 succeeded from .20; nltest DC discovery succeeded.
- Joined corp.iamlab.test; PartOfDomain True, Test-ComputerSecureChannel True, nltest successful.
- AD computer enabled; DNSHostName IAM-CL01.corp.iamlab.test; OperatingSystem Windows 11 Enterprise Evaluation.
- Moved from CN=Computers into OU=Workstations,OU=IAM-Lab,DC=corp,DC=iamlab,DC=test; verified post-move distinguished name and ADUC GUI.

## Troubleshooting and evidence
- Host inventory: 8 logical processors, approximately 32 GB RAM, 8.85 GB free at measurement; chose 4 GB client to limit resource pressure. C/D SATA SSDs, E USB HDD. Existing servers left on C, new client on D, ISO on E.
- Clipboard initially unavailable; VMware Tools installation suggested, exact installation/version not independently verified.
- Network adapter initially showed Media disconnected; subsequent DHCP lease .130 and service connectivity demonstrated restored link. Server connectivity initially failed because both server VMs were powered off (user confirmed); both tests passed after startup without firewall changes.
- Initial AD OS attribute query omitted -Properties OperatingSystem; corrected query displayed edition.
- Evidence is sanitized transcription of user screenshots; no credentials, raw host identifiers, encryption passwords or raw screenshots published.

## Next validation
- [x] Local Administrators contained Domain Admins, local Administrator and LabAdmin; Users contained Domain Users, Authenticated Users and Interactive; Remote Desktop Users empty (screenshot verified).
- [x] Alex and Jordan domain sign-ins, security group tokens and TGTs verified by screenshots. Alex IT share file write/read/delete, CIFS ticket and Finance denial verified by screenshots. Jordan Finance allowed and IT denied user-reported all passed; detailed last-test output not separately furnished.
- Verify remaining SYSVOL/NETLOGON baseline, then scope and test workstation GPOs.
- TPM specification version, VMware Tools version, final virtual disk capacity and post-join employee authentication remain unverified.

## Integrated authentication and authorization evidence — 2026-12-01

| Scenario | Outcome | Evidence quality |
|---|---|---|
| Alex IAM-CL01 sign-in / IT token and AES-256 TGT | Pass | Screenshot verified |
| Alex FQDN IT SMB read/write/delete, AES-256 cifs/IAM-FS01 service ticket | Pass | Screenshot verified |
| Alex FQDN Finance directory list and file-create attempts | Denied as intended | Screenshot verified |
| Jordan IAM-CL01 sign-in / Finance token and AES-256 TGT | Pass | Screenshot verified |
| Jordan FQDN Finance authorized / IT directory and file-create denial | Pass | User-reported; detailed screenshot not supplied |

No alternate SMB credentials were entered during the integrated tests. Windows credential cache inspection used normal (non-elevated) 64-bit PowerShell. An x86 shell initially did not find klist; in 64-bit shell klist succeeded. Get-SmbConnection returned Windows System Error 5 for Alex in both architectures; query issue remains open, but actual SMB operations succeeded. See [klist reference](../resources/kerberos-klist-cheatsheet.md).

## Next milestone: Group Policy, safe pilot

Before changing Group Policy, inspect existing GPOs and Workstations OU inheritance and confirm user/computer GP results. Create only a distinct lab-specific GPO and test a low-risk computer configuration scoped to Workstations; document baseline, rollback, result and server exclusion. Do not edit Default Domain Policy or Default Domain Controllers Policy for this exercise.
