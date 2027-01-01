# Changelog

## 2027-01-01 — MNT-003 storage health, SMART and firmware assessment accepted
- Verified five Seagate SATA HDDs, all six expected filesystem mounts, storage utilization and swap; SMART 7.4 active/enabled, five devices actually registered. All five existing SMART assessments passed; zero reallocated, pending, offline uncorrectable, reported uncorrectable and CRC counts; 24/24 displayed historical self-tests passed. No new tests initiated.
- Five EXT4 filesystems reported clean with zero kernel error/warning counters; no matching targeted storage-error messages in six retained boot records with chronology/retention limitations. Not a full media or filesystem integrity scan.
- Confirmed model-level CC49 manufacturer bulletin for ST3500418AS at CC46; serial-specific lookup yielded no results (operator-reported). Firmware update deferred and nonzero command-timeout raw values, warmer workload drive and higher-hour backup disk recorded as monitoring/recovery priorities.
- Final infrastructure validation 13/13 passed: unchanged boot/kernel, six active/enabled units including SMART, six mounts, four healthy containers, agent connected, storage dependencies preserved, 11 backup directories, next timer scheduled and zero failed units. Directory inventory is not a new integrity/restore test.
- Published [Lab 12 — MNT-003](docs/linux-homelab/12-storage-health-smart-and-firmware-assessment.md), with approved risk disposition, limitations and proposed backlog. BCP-002 off-host copies recommended next, BCP-001 Wazuh recovery and BCP-003 Timeshift restoration pending. Documentation-only closeout; no infrastructure changes.

## 2027-01-01 — SOC-008B security patch management and infrastructure recovery accepted
- Refreshed APT metadata, simulated the 12 reviewed package upgrades, recorded explicit install/restart and separate reboot authorization, and verified all 12 pinned versions after installation and reboot; no new packages or removals in the patch transaction. Separately initiated Clipman installation documented.
- Verified five critical services, four data mounts, four healthy containers, clean package checks, zero failed system units, persistent scoped audit rule, agent connection and Rsyslog configuration. Wazuh reported 2,029 scanned packages and zero vulnerable packages; scan coverage is not proof of a vulnerability-free system.
- Verified Uptime Kuma initial recovery and punctual Jan 1 03:00 backup (14 seconds), latest archive integrity and retention of 11 backup directories; six Timeshift snapshots listed. Seven manual dashboard and monitoring tests passed — operator-reported.
- Published [Lab 11 — SOC-008B](docs/linux-homelab/11-security-patch-management-and-recovery.md): formal acceptance with documented exceptions, recovery limitations and proposed follow-up backlog. Detector-specific reboot regression, Wazuh/Timeshift restoration, off-host copies, latest archive restore and desktop/storage warnings remain open; no infrastructure changes in this documentation closeout.

## 2026-12-28 — SOC-007 custom Wazuh detection engineering verified
- Created a Medium experimental Sigma-style custom rule in a user-managed integration; verified Draft-to-Test and Test-to-Custom promotion; eight controlled validation checks passed, including isolated negative cases and regression.
- Deployed one active Custom detector with a one-minute schedule. Two authorized live permission changes produced two custom findings; verified restored mode, unchanged file content, connected agent and four healthy containers. Final inventory 32 detectors (24 active, 8 inactive), 31 Standard entries preserved in the inventory.
- Published [Lab 10](docs/linux-homelab/10-custom-wazuh-detection-engineering.md), rule configuration reference and nine cropped dashboard captures. Document timestamp difference is not exact end-to-end latency. Post-update health verified; controlled reboot, audit/detector startup and further recovery tests pending.

## 2026-12-27 — Vulnerability remediation, SCA and Linux Audit validation
- SOC-005: identified six yt-dlp findings (five High, one Medium); simulated alternatives, removed unused yt-dlp and Hypnotix, preserved Celluloid/libmpv2, and verified subsequent inventory had no vulnerabilities found.
- SOC-006: recorded CIS benchmark baseline and reassessment (62 → 66 passed, 90 → 87 failed, 38 → 37 N/A, 40.789% → 43.137%). Individual changed checks not separately compared.
- Installed and validated auditd, scoped rule, local event correlation, host-agent audit integration and rule-specific Medium finding; enabled mount-aware loader and verified controlled recovery without restarting auditd. No lost events or backlog at health check; four containers healthy; reboot persistence and original-login attribution pending.
- Published nine sanitized [Wazuh dashboard captures](screenshots/linux-wazuh/README.md) and expanded [Lab 09](docs/linux-homelab/09-wazuh-siem-and-soc-validation.md). Next: SOC-007, SOC-008, targeted SCA review and Wazuh recovery.

## 2026-12-27 — Wazuh SOC validation, unattended backup and restart recovery
- Deployed version-pinned Wazuh 5.0.0 manager/indexer/dashboard with loopback-only TLS access; enrolled one native Linux endpoint and verified service/agent health.
- Verified SOC-001 privileged command, SOC-002 high-severity benign Anacron alert triage, SOC-003 failed authentication and SOC-004 real-time file creation/modification/deletion; documented evidence and limitations in [Lab 09](docs/linux-homelab/09-wazuh-siem-and-soc-validation.md).
- First unattended backup caught up on resume at 06:21 local after overnight suspend; six verified backups, 312 KiB latest directory, 29-second workflow, zero removed, checksums independently passed. Punctual 03:00 execution still pending.
- Unexpected forced restart recovery verified: disks and Docker/agent startup and health. Corrected RTC mode to UTC and confirmed XFCE inactivity sleep Never; Firefox acceleration disabled for crash troubleshooting, stability pending.
- Next: SOC-005 vulnerability investigation, then SCA, custom detection/incident reporting, Wazuh restore testing and independent service monitoring.

## 2026-12-26 — Application backup and disaster recovery automation verified
- Verified application-consistent Uptime Kuma backup, deployment metadata, isolated same-image boot, SQLite integrity and nine recovered monitor records; production remained healthy during isolated recovery.
- Installed and tested root-only backup/retention scripts, systemd service and daily persistent timer; five verified backups, original restore-tested copy protected. First calendar-triggered backup remains pending.
- Verified lock contention rejects overlapping jobs without restart or inventory changes; synthetic retention removed exactly one eligible expired directory and preserved seven others. No real backup deleted.
- Documented the integration troubleshooting and limitations in [Lab 08](docs/linux-homelab/08-application-backup-and-recovery.md); next: scheduled-run verification and read-only Wazuh feasibility assessment.

## 2026-12-26 — Controlled outage and recovery exercise accepted
- Verified the Discord recovery alert at 07:33:52 EST following the DOWN alert at 07:31:52 EST. Uptime Kuma reported two minutes of monitored downtime and a 4 ms recovery response time; actual failure injection time was not recorded.
- Confirmed post-recovery HTTP 200, removed the temporary Nginx container, and verified only the healthy Uptime Kuma container remained with Docker and containerd active. Temporary monitor cleanup reported complete.
- Updated the incident evidence, notification validation, portfolio index and roadmap. Next: application-consistent backups and restore testing.

## 2026-12-26 — Native Linux infrastructure and monitoring checkpoint
- Built Linux Mint 22.3 XFCE on a dedicated desktop; verified five-drive layout, persistent mounts, swap, graphics and cleared a failed live-media checksum service.
- Created first Timeshift RSYNC snapshot on the separate backup filesystem; OS restore not tested.
- Verified KVM/QEMU management connection, default NAT network, user permissions and persistent 1.79 TiB VM pool; guest execution remains pending.
- Installed Docker Engine and Compose; separated Docker/containerd storage, added mount-dependent startup safeguards, verified container/Compose lifecycle and normal reboot recovery.
- Deployed local-only Uptime Kuma with persistent SQLite data; verified six network, DNS and HTTP monitors, corrected HTTPS-versus-ICMP configuration, and organized three monitor groups.
- Verified Discord test and controlled outage notification. Test monitor recovery reported; post-recovery HTTP evidence, UP alert and cleanup pending.
- Published sanitized [native Linux build records](docs/linux-homelab/README.md), [incident exercise](docs/linux-homelab/07-incident-response-exercise.md) and [handoff](docs/linux-homelab/HANDOFF.md). Existing Windows IAM and WSL2 project records retained.

## 2026-12-01 — Integrated Kerberos access and klist reference
- Alex interactive domain sign-in, security token, AES-256 TGT, IAM-FS01 CIFS ticket and authorized IT/denied Finance operations verified by screenshots. 
- Jordan interactive sign-in, Finance-only group token and AES-256 TGT verified by screenshot; user reports all final Finance-allow/IT-deny checks passed (no detailed final screenshot supplied).
- Documented unresolved standard-user Get-SmbConnection Error 5 and earlier x86 klist command lookup failure; no permissions were weakened.
- Published [klist command and troubleshooting cheat sheet](docs/resources/kerberos-klist-cheatsheet.md). Next stage: read-only Group Policy baseline and scoped workstation GPO pilot.

## 2026-11-17 — Windows workstation deployment and OU placement verified
- Installed Windows 11 Enterprise Evaluation on IAM-CL01; 2 logical processors, 4 GB RAM, TPM ready, Secure Boot remediated and verified.
- Static IP 192.168.191.20/24 and AD DNS 192.168.191.10 verified; pre-join DNS and TCP tests passed. Server availability explained earlier connectivity failures.
- Domain membership, secure channel and DC discovery verified. Computer moved to Workstations OU and verified via PowerShell and ADUC.
- Recorded earlier SMB session cleanup and [Lab 06 evidence](docs/iam/06-workstation-deployment.md). Employee sign-ins, Kerberos and GPO remain pending.

## 2026-11-15 — Integrated learning roadmap expanded
- Added dedicated IAM engineering, scripting/automation and Blue Team/SOC learning plans with reference links, practical exercises and evidence gates.
- Added TryHackMe practice as a complement to independent SOC engineering; Wazuh, Splunk, Sentinel and other tools remain proposed.
- Updated master roadmap and resource navigation; preserved all 43 original resource links and the verified 4/4 SMB authorization results.
- Next: close workstation/Kerberos validation and introduce a scoped read-only PowerShell inventory exercise. No new software deployed or lab tests claimed.

## 2026-11-14 — Employee RBAC authorization verified
- Both employee identities, departmental group nesting, AD authorization groups and selected file server local privileged groups reviewed.
- Host TCP 445 connectivity succeeded; explicit employee SMB credentials verified via Get-SmbConnection (SMB 3.1.1).
- Alex IT and Jordan Finance file create/read/write/modify/delete passed; Alex Finance and Jordan IT directory listing and file creation denied as expected. Four scenarios passed (22/22 checklist observations).
- Recorded sanitized evidence and authentication troubleshooting in [Lab 05](docs/iam/05-file-server-rbac-plan.md). Kerberos and separate domain workstation sessions remain pending.

## 2026-11-14 — Finance SMB share created and verified
- Confirmed IAM-FS01, existing Finance directory and no Finance share returned by baseline query.
- Created `Finance` with backing path `C:\LabShares\Finance` and access-based enumeration.
- Independent share ACL query showed only BUILTIN\Administrators Full and CORP\DL_Finance_Share_RW Change, both Allow.
- Both departmental SMB and NTFS configurations are documented as verified; effective employee access remains untested.
- Next: verify Alex and Jordan account/group membership and perform positive and negative SMB authorization tests.

## 2026-11-13 — IT SMB share created and validated
- Confirmed no preexisting `IT` SMB share, then `New-SmbShare` created `\\IAM-FS01\IT` with backing path `C:\LabShares\IT` and description `IAM Lab - IT Department`.
- `Get-SmbShare` confirmed access-based folder enumeration (`AccessBased`).
- `Get-SmbShareAccess -Name IT` displayed **only** two Allow entries: `BUILTIN\Administrators` Full and `CORP\DL_IT_Share_RW` Change; no broad Everyone/Users share grants were shown.
- Existing NTFS folder ACL was already verified. Actual network access by non-admin employees is **not yet tested**.
- Next: create and verify Finance share and its separate share-level ACL before cross-department authorization tests.

## 2026-11-13 — Finance NTFS ACL verified; both folders ready for SMB share configuration
- `icacls C:\LabShares\Finance /grant:r` successfully granted SYSTEM/Administrators FullControl and `CORP\DL_Finance_Share_RW` Modify; `icacls /inheritance:r` completed successfully.
- `Get-Acl` on `C:\LabShares\Finance` showed exactly three explicit Allow ACEs: SYSTEM FullControl, Administrators FullControl, and `CORP\DL_Finance_Share_RW` Modify/Synchronize; `IsInherited=False` for all and `AreAccessRulesProtected=True`.
- IT and Finance folder ACL configuration and inheritance checks are now independently verified. SMB share creation and actual end-user authorization tests remain pending.
- Next: explicitly scope share-level SMB permissions for IT and Finance; confirm share ACLs before attempting non-admin access tests.

## 2026-11-13 — IT NTFS DACL verified; Finance next
- Final `icacls` and `Get-Acl` output showed exactly three explicit Allow entries on `C:\LabShares\IT`: SYSTEM FullControl, Administrators FullControl, and `CORP\DL_IT_Share_RW` Modify/Synchronize.
- No broad `Users`, `Everyone`, or `Authenticated Users` ACEs remained; `IsInherited=False` for each entry and `AreAccessRulesProtected=True`.
- IT folder NTFS access **configuration verified**, but effective per-user access through SMB remains untested.
- Next: apply and independently verify equivalent least-privilege DACL on `C:\LabShares\Finance`. Do not create SMB shares until both ACLs have been verified.

## 2026-11-13 — IT folder NTFS ACL change applied (validation pending)
- `icacls C:\LabShares /save C:\IAM-Lab-ACL-Backup\before-ntfs-change.acl /T` completed for all three objects, with 0 failures.
- On IAM-FS01, `icacls` successfully applied explicit SYSTEM and Administrators FullControl and `CORP\DL_IT_Share_RW` Modify to the IT folder.
- `icacls C:\LabShares\IT /inheritance:r` succeeded, removing inherited ACEs from the IT folder.
- **Still pending:** read-only final `icacls`/`Get-Acl` verification that no broad entries remain and required entries are present; no Finance permissions or SMB shares have yet been modified/created.

## 2026-11-13 — NTFS permission baseline inspected
- Read-only `Get-Acl` inspection on IAM-FS01 showed both department folders inheriting `BUILTIN\\Users` ReadAndExecute, AppendData, and CreateFiles permissions, as well as inherited SYSTEM and Administrators FullControl. The Finance folder also shows an explicit Administrators FullControl ACE.
- Broad inheritance needs removal on each child folder before publishing departmental SMB shares. Next: save ACL backup, disable inheritance on IT and grant SYSTEM/Administrators full control and the IT resource group Modify, then inspect resulting ACL before modifying Finance.
- No NTFS permission changes or SMB shares have yet been verified.

## 2026-11-13 — AGDLP scope complete and lab folders created
- PowerShell confirmed `DL_IT_Share_RW` has `GroupScope = DomainLocal` and `GroupCategory = Security`; Finance group scope/category and both Global group nestings were confirmed previously.
- On IAM-FS01, `Get-ChildItem C:\LabShares -Directory` returned both `Finance` and `IT` directories at their intended paths.
- No NTFS access modifications or SMB shares have been configured yet; next step is a read-only ACL inspection followed by a scoped permissions plan preserving SYSTEM and Administrators access.

## 2026-11-13 — Resource-level security group nesting verified
- ADUC shows `DL_IT_Share_RW` and `DL_Finance_Share_RW` alongside the four departmental Global security groups under `IAM-Lab/Groups`.
- `Get-ADGroupMember DL_IT_Share_RW` returned exactly the intended `GG_IT_Employees` group in the displayed output; Finance returned `GG_Finance_Employees`.
- PowerShell screenshot confirms `DL_Finance_Share_RW` is DomainLocal / Security; IT resource group scope is not fully visible and is pending explicit confirmation.
- Next action: create new empty IT/Finance folders on IAM-FS01, then configure and validate least-privilege NTFS/SMB permissions before exposing shares. No file-share access tests have been performed yet.

## 2026-11-13 — IAM-FS01 Servers OU move confirmed in PowerShell
- A fresh `Get-ADComputer -Identity IAM-FS01 | Select Name,DistinguishedName` query confirmed `CN=IAM-FS01,OU=Servers,OU=IAM-Lab,DC=corp,DC=iamlab,DC=test`.
- The earlier `CN=Computers` result came from before the move; this new independent test confirms the final OU location.
- Next lab step: create domain-local groups `DL_IT_Share_RW` and `DL_Finance_Share_RW` in the IAM-Lab Groups OU and nest departmental Global groups. Actual SMB/NTFS permissions remain unconfigured and untested.

## 2026-11-13 — IAM-FS01 computer account organization
- `Get-ADComputer` on IAM-DC01 confirmed IAM-FS01 is enabled and identified as Windows Server 2025 Standard Evaluation; initial distinguished name was in the default `CN=Computers` container.
- Active Directory Users and Computers screenshot now shows IAM-FS01 beneath `IAM-Lab/Servers`, indicating the object was moved in the GUI.
- A fresh post-move PowerShell distinguished-name verification is still pending; existing PowerShell output predates or does not yet reflect the move.
- Next: independently confirm `CN=IAM-FS01,OU=Servers,OU=IAM-Lab,DC=corp,DC=iamlab,DC=test` before creating resource permission groups and shares.

## 2026-11-12 — Captured 13 cybersecurity portfolio ideas
- Added [Security Portfolio Backlog](SECURITY-PORTFOLIO-BACKLOG.md) covering 4 Detection & Response ideas, 3 Threat Intelligence & Investigation ideas, 5 Security Engineering ideas, and 1 AI & Security idea.
- Preserved all 13 supplied source links without claiming their destinations were reviewed.
- Defined a consistent recruiter-facing documentation/evidence standard: objective, architecture, test methodology, findings, limitations, lessons learned and sanitization.
- Preserved the Windows Active Directory project as the active lab; its extra project idea is treated as an extension rather than a new completed project.

## 2026-11-11 — IAM-FS01 computer trust confirmed
- On IAM-FS01, `Get-CimInstance Win32_ComputerSystem` reported `PartOfDomain : True` and `Domain : corp.iamlab.test`.
- `Test-ComputerSecureChannel -Verbose` returned `True` and reported that the secure channel with the domain is in good condition.
- `nltest /dsgetdc:corp.iamlab.test` successfully discovered `IAM-DC01.corp.iamlab.test` at `192.168.191.10`.
- AD computer account location has not yet been verified; next action is to inspect and relocate IAM-FS01 into the lab Servers OU. No SMB/NTFS shares have been configured yet.

## 2026-11-11 — IAM-FS01 joined to Active Directory
- Verified IAM-FS01 source IP `192.168.191.11` and DNS server `192.168.191.10` in PowerShell screenshot.
- Verified TCP connectivity from IAM-FS01 to IAM-DC01 on LDAP 389 and Kerberos 88 (`TcpTestSucceeded : True`).
- Server Manager shows `IAM-FS01` joined to `corp.iamlab.test` with the domain firewall profile enabled.
- Next: run secure-channel validation on the member server, verify the AD computer object, and organize the server account in the Servers OU. SMB/NTFS shares have not yet been created.

## 2026-11-11 — IAM-FS01 Active Directory DNS discovery verified
- On IAM-FS01, an explicit query to `192.168.191.10` returned the `corp.iamlab.test` A record (`192.168.191.10`).
- An LDAP DC discovery SRV query returned target `iam-dc01.corp.iamlab.test` and its A record (`192.168.191.10`).
- Windows DNS service discovery succeeded; the guest adapter's assigned DNS server and static IP still need confirmation before domain join.

## 2026-11-11 — IAM-FS01 identity and OS verified
- Verified Windows Server 2025 Standard Evaluation (build 10.0.26100) from PowerShell executed inside IAM-FS01.
- Verified in-guest hostname `IAM-FS01` and successful local Administrator sign-in.
- Next: validate VMware Tools and configure VMnet1 static IP/DNS before attempting a domain join.

## 2026-11-11 — IAM-FS01 installation milestone
- Reported IAM-FS01 Windows Server setup reached the local Administrator account creation stage; in-guest sign-in, edition, hostname and network settings still need verification.
- Kept domain join, file shares and permission testing marked as incomplete.

## 2026-11-11 — Portfolio launch
- Created the central Project-Lab portfolio and linked related IAM, Docker, proxy, monitoring and analytics repositories.
- Documented Windows Server 2025 installation, Active Directory forest, DNS, initial IAM directory layout and group checks.
- Recorded the firewall troubleshooting exercise and successful host-to-VM ping.
- Recorded Jordan Lee onboarding as user-reported completion, awaiting the next independent PowerShell verification.
- Recorded IAM-FS01 as VM configuration created; Windows Server installation and resource-permissions validation are planned.
- Added reusable read-only verification scripts, lab documentation, screenshot guidance and issue template.

## 2026-11-10 — Windows Active Directory foundation
- Installed IAM-DC01 on VMware Workstation using Windows Server 2025 Desktop Experience.
- Configured VMware VMnet1 host-only networking and a fixed lab IP address.
- Created the corp.iamlab.test forest with AD DS, DNS, and Global Catalog.
- Validated key domain services and domain-controller diagnostics.
- Created departmental OUs, fictional user accounts and four global departmental security groups.
