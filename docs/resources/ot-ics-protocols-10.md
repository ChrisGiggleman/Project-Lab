# 10 OT/ICS Protocols Every Defender Should Know

> A searchable, defensive reference adapted from the user-shared infographic **“Top 10 OT/ICS Protocols Every Defender Should Know”**, attributed in the graphic to **Mike Holcomb** ([website](https://www.mikeholcomb.com/)).

**Scope:** The **10 protocols** from the infographic are preserved in their original order. Ports below are common defaults, **not** indicators that a service is safe, unsafe, present or exploitable. Where the graphic uses sweeping security warnings, the table includes important technical qualifications from protocol organizations and vendor materials.

[OT/ICS defender roadmap](ot-ics-cyber-defender-roadmap.md) · [OT/ICS reading list](ot-ics-reading-list.md) · [Learning resource hub](cloud-learning-games.md)

## Protocol quick-reference table

| # | Protocol | Typical port / identifier | Used for | Defensive security note | Authoritative starting point |
|---:|---|---|---|---|---|
| 1 | **Modbus / Modbus TCP** | `TCP 502 (traditional Modbus/TCP); TCP 802 (Modbus Security)` | Simple industrial device/controller reads and commands | Traditional Modbus/TCP has no built-in encryption or peer authentication; Modbus Security adds TLS-based protection | [Reference](https://www.modbus.org/modbus-specifications) |
| 2 | **S7comm (Siemens S7)** | `TCP 102 / ISO-on-TCP` | Siemens PLC programming, engineering and controller communications | Classic variants present significant exposure if reachable; exact authentication and protections depend on model/firmware and feature set | [Reference](https://docs.tia.siemens.cloud/r/simatic_s7_1200_manual_collection_enus_20/communication/communication-protocols-and-ports-used-by-ethernet-communication) |
| 3 | **DNP3** | `TCP/UDP 20000 (common)` | Remote telemetry and supervisory control in utilities (including electricity and water) | DNP3 Secure Authentication and other profiles exist; do not equate all DNP3 implementations with unauthenticated traffic | [Reference](https://www.dnp.org/About/Overview-of-DNP3-Protocol) |
| 4 | **EtherNet/IP + CIP** | `TCP/UDP 44818 (explicit/discovery); UDP 2222 (I/O)` | Industrial Ethernet and Common Industrial Protocol in automation equipment | CIP Security exists; distinguish ordinary CIP from secured deployments and understand I/O behavior | [Reference](https://www.odva.org/technology-standards/key-technologies/ethernet-ip/) |
| 5 | **BACnet / BACnet-IP** | `UDP 47808 (BACnet/IP default)` | Building automation: HVAC, lighting and access systems | Classic BACnet/IP may lack adequate protections; BACnet Secure Connect (BACnet/SC) provides a secured alternative | [Reference](https://bacnetinternational.org/bacnetsc/) |
| 6 | **OPC UA** | `TCP 4840 (common OPC UA binary endpoint)` | Interoperable industrial data exchange and device integration | Supports certificates, signing and encryption, but actual protection depends on endpoint policy/mode and configuration | [Reference](https://reference.opcfoundation.org/specs/OPC-10000-2/4.5) |
| 7 | **PROFINET** | `EtherType 0x8892 for PROFINET real-time Ethernet` | Time-sensitive industrial Ethernet control and device communication | Some real-time traffic is Layer 2, not IP; a TCP/UDP-only inventory misses traffic; topology-aware, passive review matters | [Reference](https://www.profinet.com/community/faq) |
| 8 | **IEC 60870-5-104** | `TCP 2404 (typical)` | Telecontrol over IP for electric power and other utilities | The common default is not a guarantee of security; assess applicable secured profiles and deployed controls | [Reference](https://webstore.iec.ch/en/publication/25035) |
| 9 | **IEC 61850 (MMS / GOOSE / SV)** | `MMS typically TCP 102; GOOSE EtherType 0x88B8; sampled values EtherType 0x88BA` | Substation communication, telemetry, protection and power automation | It is a protocol suite: GOOSE is time-sensitive Ethernet traffic; protection of each message type requires distinct controls | [Reference](https://webstore.iec.ch/en/publication/75090) |
| 10 | **HART / HART-IP** | `Classic HART: 4–20 mA analog loop with digital signaling; HART-IP: port 5094` | Process measurement and field instrumentation | Separate the wired field-loop protocol from IP-carried HART. Transport and security capabilities vary by product and generation | [Reference](https://www.fieldcommgroup.org/technologies/HART-IP) |

## Important nuances compared with the infographic

- **“No username, no password, no encryption” is not universally true.** Classic Modbus/TCP, many older fieldbus arrangements and some legacy devices were not designed for untrusted networks. However, security-capable variants and profiles exist for several protocols. Review **what is actually enabled**, not just the protocol name.
- **Modbus:** conventional TCP/502 and TLS-based Modbus Security TCP/802 are different deployments.
- **OPC UA:** security can be configured to use signing and encryption; it can also be configured with weaker choices such as SecurityMode None. Do not claim the protocol is intrinsically insecure.
- **DNP3:** has Secure Authentication; actual deployments vary.
- **EtherNet/IP:** uses CIP and can support CIP Security; do not mistake the name “IP” for “Internet Protocol” in this product name alone—it means *Industrial Protocol*.
- **PROFINET and IEC 61850 GOOSE:** Layer 2 Ethernet frames may not appear in an IP-port-only scan or a flow collector that only handles TCP/UDP.
- **HART:** conventional HART over a 4–20 mA loop is not simply “port 5094”; that number is used by HART-IP.
- **IEC 61850:** MMS and GOOSE are not interchangeable: MMS is a client/server mapping; GOOSE is a rapid event-oriented message type.

## Defensive study plan (no production probing)

1. **Learn each protocol’s role:** who normally communicates, what process a command could affect, and what happens when messages are lost or delayed.
2. **Collect an approved, pre-recorded PCAP:** distinguish *normal* protocol metadata, endpoints and traffic patterns in an offline analysis environment.
3. **Document secure vs legacy modes:** identify intended segmentation, permitted routes, authentication, transport integrity and monitoring limitations.
4. **Define a passive detection hypothesis:** for example, unexpected controller conversation partners or configuration-change activity **in synthetic data**. Validate plausible maintenance exceptions.
5. **Assess safety before response:** any live blocking, scanning or containment proposal requires engineering, operations and safety review.

### Additional primary references

- [Modbus Organization specifications](https://www.modbus.org/modbus-specifications)
- [DNP Users Group](https://www.dnp.org/About/Overview-of-DNP3-Protocol)
- [ODVA — EtherNet/IP and CIP](https://www.odva.org/technology-standards/key-technologies/ethernet-ip/)
- [BACnet International — BACnet/SC](https://bacnetinternational.org/bacnetsc/)
- [OPC Foundation — Security Model](https://reference.opcfoundation.org/specs/OPC-10000-2/4.5)
- [PROFINET FAQ (real-time EtherType)](https://www.profinet.com/community/faq)
- [IEC 60870-5-104](https://webstore.iec.ch/en/publication/25035)
- [IEC 61850](https://webstore.iec.ch/en/publication/75090)
- [FieldComm Group — HART-IP](https://www.fieldcommgroup.org/technologies/HART-IP)
- [NIST Guide to OT Security (SP 800-82 Rev. 3)](https://csrc.nist.gov/pubs/sp/800/82/r3/final)

**Safety:** This is a reference for understanding and defending authorized systems. Do not initiate active scans, write control registers, issue PLC commands or replay traffic against live OT devices or third-party facilities. Failure can affect equipment and physical safety.

**Source attribution:** Mike Holcomb, as credited in the shared image. **Recorded:** December 4, 2026. No original infographic image copied to this repository.
