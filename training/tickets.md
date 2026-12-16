# Practice queue

Use [the practice desk](README.md) for command names and [container setup](containers/README.md) for service prerequisites. Enter the Linux shell with `Invoke-PracticeCompose exec linux sh`. Use only fictional data and the dedicated project. Record changes and leave services healthy. Each ticket is independent unless a prerequisite is listed.

## IAM-101

A manager needs a new starter E109, Robin Vale, in HR.

- **Objective** — Preview and provision a least-privilege account.
- **Start** — Fresh directory
- **Expected** — One active starter with baseline access only
- **Validate** — Compare counts before preview, after preview and after application. Check history.

## IAM-102

Payroll has approved a transfer of E105 to Support.

- **Objective** — Prevent old entitlements following a move.
- **Start** — Fresh directory
- **Expected** — New team rights with no prior access paths
- **Validate** — Compare Review and Files before and after, including indirect paths.

## IAM-103

HR reports E101 has left the company.

- **Objective** — Disable access while preserving evidence.
- **Start** — Fresh directory
- **Expected** — Disabled record retained without memberships
- **Validate** — Check roster, group paths and before/after history.

## IAM-104

Finance approves temporary editor coverage for E101.

- **Objective** — Administer RBAC and test a negative case.
- **Start** — Fresh directory and one approved editor
- **Expected** — Grant and revoke recorded with no residual editor membership
- **Validate** — Test one disallowed cross-team grant and check history.

## IAM-105

HR supplies a three-person intake file. A retry may duplicate an employee.

- **Objective** — Validate atomic bulk provisioning.
- **Start** — Fresh directory plus intake.csv
- **Expected** — No partial update on failure and exactly three accepted joiners
- **Validate** — Compare counts and history across an invalid batch, clean import and retry.

## IAM-106

Audit requests a 90-day access recertification across departments.

- **Objective** — Distinguish inactivity, policy drift and excessive file access.
- **Start** — Fresh directory. No exceptions are documented.
- **Expected** — Prioritized review list with a reason and owner for each finding
- **Validate** — Reconcile Inactive, Review and Files. Explain the impact of the two permission layers.

## SOC-201

The help desk reports a user could not sign in around 08:04 UTC.

- **Objective** — Correlate failures with subsequent successes.
- **Start** — Synthetic events only
- **Expected** — Time-ordered triage note with a defensible disposition
- **Validate** — Group by actor, check event sequence and identify missing context.

## SOC-202

A team owner questions two group additions. Only the Support intake change was approved.

- **Objective** — Reconcile membership changes with approval evidence.
- **Start** — Synthetic events and fresh IAM directory
- **Expected** — Separate the authorized and unverified changes
- **Validate** — Identify operator, subject, role, time and approval evidence.

## SOC-203

The file service disappeared around 09:15 UTC.

- **Objective** — Distinguish planned shutdown, enforcement and crash indicators.
- **Start** — Synthetic LAB-FS events
- **Expected** — A concise incident timeline and next evidence request
- **Validate** — Correlate two sources and calculate the warning interval.

## SOC-204

A web monitor reports a short outage. Operations asks whether an administrator caused it.

- **Objective** — Estimate availability and avoid false attribution.
- **Start** — Synthetic LAB-LINUX events
- **Expected** — Observed failure window and uncertainty documented
- **Validate** — Count failed samples, locate last good and first recovery and assess administrative evidence.

## LIN-301

Operations needs a controlled handoff directory for shift notes.

- **Objective** — Practice ownership, modes and umask.
- **Start** — Base stack. Enter the Linux shell.
- **Expected** — A new private directory and non-public note in /work
- **Validate** — Inspect numeric modes and ownership before exiting.

## LIN-302

A support lead wants the most frequent status in a sample log.

- **Objective** — Build a repeatable text pipeline.
- **Start** — Base Linux shell. Input lines are OK, FAIL, OK and WAIT.
- **Expected** — A sorted frequency table without editing source data
- **Validate** — Check the total and verify repeated runs agree.

## LIN-303

Capacity planning requests a storage and process baseline.

- **Objective** — Differentiate filesystem capacity, directory usage and process state.
- **Start** — Base Linux shell
- **Expected** — A three-measurement baseline with units
- **Validate** — Explain why /work usage may differ from filesystem usage.

## DOC-401

Service desk needs a current container health inventory.

- **Objective** — Compare desired and runtime state.
- **Start** — Base stack ready
- **Expected** — A local inventory covering services, ports and health
- **Validate** — Compare inventory and project status. Identify which services have explicit probes.

## DOC-402

A maintenance window permits one outage of the training web service.

- **Objective** — Practice isolated stop, verification and recovery.
- **Start** — Base stack ready
- **Expected** — Origin recovers and Linux remains up
- **Validate** — Observe HTTP status and container health before, during and after.

## DOC-403

An operator needs proof that a practice volume can be recovered without replacing it.

- **Objective** — Rehearse backup integrity and restore isolation.
- **Start** — Create a new synthetic marker under /work and record its sha256sum.
- **Expected** — A matching marker in a distinct restored volume
- **Validate** — Compare the original and restored file hashes, then resume the original writer.

## WEB-501

A release engineer needs a direct Nginx smoke test.

- **Objective** — Verify HTTP status and page identity.
- **Start** — Base web healthy
- **Expected** — A direct 200 response with the intended build
- **Validate** — Inspect both status and body. Contrast a missing path.

## WEB-502

A support portal needs a friendly name without modifying desktop DNS.

- **Objective** — Configure name-based routing.
- **Start** — Optional tools initialized. No existing portal.test route.
- **Expected** — The training hostname returns the same page as the origin
- **Validate** — Compare content with and without the expected Host header.

## WEB-503

An upstream maintenance drill must distinguish origin failure from proxy failure.

- **Objective** — Correlate direct and proxied responses.
- **Start** — WEB-502 complete
- **Expected** — Reversible outage limited to the practice origin
- **Validate** — Show that the proxy remains available during origin interruption and recovers afterward.

## MON-601

Service desk wants an internal availability check for the portal.

- **Objective** — Choose the correct network vantage point.
- **Start** — Tools initialized and web healthy
- **Expected** — A passing internal HTTP monitor
- **Validate** — Observe two consecutive successful samples.

## MON-602

The incident lead wants outage detection and recovery timestamps.

- **Objective** — Measure heartbeat delay and recovery.
- **Start** — MON-601 complete
- **Expected** — One measured incident with web restored
- **Validate** — Compare monitor history against actual stop and start times.

## MON-603

An analyst needs to distinguish wrong content from transport failure.

- **Objective** — Compare keyword and availability monitoring.
- **Start** — MON-601 complete
- **Expected** — An independent content monitor passes after correcting a synthetic mismatch
- **Validate** — Demonstrate the availability check stays green during the content mismatch.
