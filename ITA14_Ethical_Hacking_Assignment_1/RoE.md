# Rules of Engagement (RoE) — SentryCare Multi-Specialty Hospital (Krishnagiri) Isolated Lab Replica

## Document Control & Authorization Summary

| Field | Detail |
| :--- | :--- |
| Document ID | `ROE-ITA1424-A1-192511064` |
| Version | 1.0 (Academic Assignment Submission) |
| Course | ITA1424 — Ethical Hacking |
| Assignment | Assignment 1 (CO1 — Ethical Hacking Foundations, Legal Compliance & Manual Security Auditing) |
| Institution | SIMATS Engineering (Saveetha Institute of Medical and Technical Sciences) |
| Candidate / Authorized Tester | Purushothaman V |
| Registration Number | 192511064 |
| Target Environment | SentryCare Multi-Specialty Hospital (Krishnagiri) — Isolated Local Lab Replica (Synthetic Data Only) |
| Engagement Type | Authorized Grey-Box / White-Box Academic Security Assessment & Manual Baseline Audit |
| Assessment Window | 30 December 2026, 00:00 IST to 06 January 2027, 23:59 IST (1-Week / 7-Day Window) |
| Daily Permitted Testing Hours | 08:00 IST – 22:00 IST |
| Classification | Academic Lab Use Only — Strictly Non-Production |
| Authorization Status | Issued for Coursework Review (Effective Upon Faculty Acknowledgement) |

---

## 1. Purpose and Authorization Statement

This Rules of Engagement (RoE) document defines the authorized boundaries, technical scope, operational constraints, legal compliance obligations, data-handling requirements, and emergency escalation procedures governing the security assessment and CIS-style manual audit of the **SentryCare Multi-Specialty Hospital (Krishnagiri) isolated lab replica** conducted as part of **ITA1424 Ethical Hacking — Assignment 1 (CO1)** at **SIMATS Engineering**.

Authorization is granted strictly to **Purushothaman V (Reg No: 192511064)** solely for controlled, non-destructive academic testing within an isolated local virtual machine environment containing **synthetic, non-personal data**. No activity described herein authorizes access to, scanning of, or interaction with any live hospital infrastructure, production clinical systems, campus networks, external servers, or real patient health information.

---

## 2. Assessment Schedule & 1-Week Window

The authorized engagement period spans exactly **one week (7 calendar days)**, from **30 December 2026 at 00:00 IST** through **06 January 2027 at 23:59 IST** (UTC+05:30). Testing outside this window is strictly unauthorized.

| Phase | Dates (IST) | Permitted Activities |
| :--- | :--- | :--- |
| Phase 1 — Setup & Isolation Verification | 30 December 2026 | Verify host-only network isolation, confirm no internet/NAT egress on target VMs, capture clean pre-assessment VM snapshots, verify NTP clock alignment. |
| Phase 2 — Manual Audit & Discovery (Task 1) | 31 December 2026 – 01 January 2027 | Execute the 10-item CIS-style manual baseline audit (`checklist.md`), gentle host-only service discovery, and configuration review. |
| Phase 3 — Controlled Verification | 02 January 2027 – 03 January 2027 | Perform non-destructive verification of identified configuration weaknesses using synthetic accounts only; capture minimal redacted evidence. |
| Phase 4 — Evidence Sanitization & Analysis | 04 January 2027 | Sanitize screenshots and command outputs, classify findings by severity, map remediation steps, confirm zero persistent artifacts left on targets. |
| Phase 5 — Reporting & Lab Reset | 05 January 2027 – 06 January 2027 | Finalize Assignment 1 deliverables (`report.md`, `checklist.md`), revert lab VMs to clean baseline snapshots, archive encrypted lab records locally. |

**Automatic Expiry:** All testing authorization expires automatically at **23:59 IST on 06 January 2027**. Any extension requires fresh written approval from the ITA1424 Course Faculty Coordinator prior to further testing.

---

## 3. Target Scope (Isolated VM Lab Replica)

### 3.1 Network Isolation & Hypervisor Controls

All testing must occur strictly inside an isolated, local host-only virtual network segment (`192.168.56.0/24`) hosted on the candidate's dedicated assessment machine:

- **Adapter Mode:** VirtualBox / VMware Host-Only or Internal Network only. **Bridged networking is strictly prohibited.**
- **External Connectivity:** No NAT, default gateway egress, VPN bridging, or internet routing is permitted on target replica VMs during active assessment phases.
- **Host Firewalling:** Host-to-campus and lab-to-LAN forwarding must remain disabled throughout the engagement.
- **Baseline Snapshots:** Clean pre-test snapshots of every target VM must be created before any assessment command is run to guarantee rapid rollback.
- **Synthetic Data Mandate:** All clinical, patient, staff, and administrative records inside the replica VMs are entirely fictional and synthetic.

### 3.2 In-Scope Lab Assets

| Asset IP (Host-Only) | Hostname | Role in SentryCare Lab Replica | Permitted Assessment Focus |
| :--- | :--- | :--- | :--- |
| `192.168.56.10` | `sentrycare-web-lab` | Patient Portal Web Replica | Web server hardening, TLS config, session headers, auth checks |
| `192.168.56.20` | `sentrycare-ehr-lab` | Electronic Health Record (EHR) Replica | Access control, RBAC, password policy, patching, service review |
| `192.168.56.30` | `sentrycare-db-lab` | Synthetic Clinical Database Replica | Authentication, encryption-at-rest config, privilege review (no bulk export) |
| `192.168.56.40` | `sentrycare-mgmt-lab` | Admin & Logging Console Replica | Audit logging, NTP sync, retention settings, backup/snapshot readiness |
| `192.168.56.100` | `kali-auditor-192511064` | Authorized Assessment VM (Source Host) | Permitted origin for all approved audit and enumeration commands |

### 3.3 Explicitly Out-of-Scope Assets

The following assets and targets are **strictly off-limits** under all circumstances:

- Any live, production, or internet-facing hospital, clinic, diagnostic lab, or healthcare portal (including any real-world organization sharing a similar name).
- SIMATS Engineering campus networks, Wi-Fi infrastructure, Learning Management System (LMS), email servers, identity providers, and administrative systems.
- Devices, laptops, servers, or virtual machines belonging to other students, faculty, or third parties.
- Public IP addresses, third-party SaaS/cloud APIs, DNS resolvers, and ISP infrastructure.
- Host operating system services and files located outside the isolated lab hypervisor directory.
- Real human personnel, students, patients, or faculty (zero social engineering or physical intrusion).

---

## 4. Permitted vs. Prohibited Activities

### 4.1 Permitted Activities

- Manual inspection of OS, web server, EHR application, database, and firewall configurations against the 10-item CIS-style checklist (`checklist.md`).
- Low-rate, controlled service discovery and port enumeration strictly inside `192.168.56.0/24` (e.g., polite/normal timing flags; no aggressive flooding).
- Banner grabbing, TLS cipher/certificate verification, HTTP security header inspection, and session cookie attribute checks.
- Authentication and authorization testing using only designated synthetic test accounts.
- Non-destructive proof-of-concept validation sufficient solely to prove existence of a misconfiguration or weakness.
- Local capture of minimal, sanitized screenshots and log excerpts solely for Assignment 1 academic grading.

### 4.2 Strictly Prohibited Activities

- **No Denial of Service (DoS / DDoS):** SYN floods, UDP floods, HTTP floods, Slowloris, fork bombs, stress/load testing, aggressive fuzzing, or any traffic pattern intended or likely to degrade availability, exhaust CPU/RAM/disk, or crash replica services.
- **No Data Exfiltration:** Bulk dumping, scraping, exporting, downloading, or copying of database tables, synthetic patient records, password hashes, or system secrets outside the isolated lab VM. Uploading raw lab data, credentials, or packet captures to public cloud storage, paste sites, or external AI/file-sharing services is strictly prohibited.
- **No Malware or Destructive Payloads:** No ransomware, wipers, worms, trojans, destructive exploits, file corruption, or unauthorized modification/deletion of system binaries or clinical simulation records.
- **No Persistence or Evasion:** No backdoors, unauthorized user creation, cron/scheduled task persistence, rootkits, external reverse shells, hypervisor escape attempts, or disabling/tampering with audit logs.
- **No Automated Credential Attacks:** No brute-forcing, credential stuffing, or password spraying against real accounts or external identity services.
- **No ARP/DNS Poisoning Outside Lab Scope:** No Layer 2/Layer 3 interception, MITM spoofing, or packet sniffing on any network adapter outside the isolated `192.168.56.0/24` host-only interface.
- **No Social Engineering or Physical Intrusion:** No phishing, vishing, smishing, pretexting, tailgating, USB drops, or unauthorized physical access.

---

## 5. Data Handling, Confidentiality & Evidence Hygiene

1. **Synthetic Data Only:** If any unexpected file resembling real personal data, real patient records (PHI), or actual credentials is encountered, testing must halt immediately and the Course Faculty Coordinator must be notified.
2. **Minimal Evidence Principle:** Only the minimum evidence necessary to substantiate each CIS audit check or finding (e.g., clipped configuration lines, status outputs, redacted screenshots) may be collected.
3. **Redaction Before Submission:** All sensitive tokens, private keys, session cookies, and synthetic password strings must be masked or truncated prior to inclusion in `report.md` or `checklist.md`.
4. **Encrypted Local Storage:** Working notes, logs, and screenshots are stored exclusively on the candidate's local encrypted workspace during the 1-week window.
5. **Post-Engagement Cleanup:** On or before **06 January 2027**, temporary exploit artifacts and test scripts must be removed, all target VMs must be reverted to their clean pre-assessment snapshots, and raw packet captures must be securely deleted after academic submission verification.

---

## 6. Emergency Stop Conditions & Incident Escalation

### 6.1 Immediate Stop Triggers

Testing must cease **immediately** if any of the following events occur:

- Discovery of an active bridged network adapter, unexpected NAT egress, or packet routed outside `192.168.56.0/24`.
- Accidental targeting of an out-of-scope IP address or campus/external hostname.
- Suspected presence of genuine PII, PHI, or live institutional credentials inside the lab image.
- Unexpected instability, crash, or resource exhaustion on the host OS or assessment VMs.
- Any security alert raised by SIMATS Engineering IT or lab monitoring infrastructure.

### 6.2 Response & Escalation Protocol

1. **Halt** all active scanning, commands, and assessment tools immediately.
2. **Isolate** the affected virtual machine by disconnecting its virtual network interface (do not wipe or overwrite logs).
3. **Document** the exact IST timestamp, source IP, destination IP, command executed, and observed behavior.
4. **Preserve** hypervisor, OS, and application logs intact for review.
5. **Notify** the escalation contact listed below before attempting any recovery or resumption of testing.
6. **Resume** only after receiving explicit written clearance from the ITA1424 Course Faculty Coordinator.

### 6.3 Authorized Contacts & Escalation Points

| Role | Entity / Contact Detail | Responsibility |
| :--- | :--- | :--- |
| Candidate / Lead Tester | Purushothaman V — Reg No: 192511064, SIMATS Engineering | Executes authorized lab assessment; enforces stop conditions and evidence hygiene |
| Academic Oversight | Course Faculty Coordinator — ITA1424 Ethical Hacking, SIMATS Engineering | Scope approval, stop-event clearance, extension authority, grading review |
| Lab / Campus IT Escalation | Departmental Lab Administrator & Institutional IT Security Desk, SIMATS Engineering | Network isolation verification and campus-level incident coordination |
| National Incident Reference | Indian Computer Emergency Response Team (CERT-In) — `incident@cert-in.org.in` / Helpline `1800-11-4949` | Mandatory national reporting body for real-world reportable cyber incidents under Section 70B |

---

## 7. Legal & Regulatory Compliance Framework (India)

This assessment is structured to comply strictly with applicable Indian cyber law and national cybersecurity directions. Because unauthorized testing outside the approved isolated lab constitutes a civil wrong and/or criminal offence under Indian law, all activities remain bounded strictly within the written scope above.

### 7.1 Information Technology Act, 2000 (as amended by IT Amendment Act, 2008)

| Section | Statutory Offence / Provision | Statutory Penalty (Summary) | RoE Safeguard Ensuring Compliance |
| :--- | :--- | :--- | :--- |
| **Section 43** | Penalty and compensation for damage to computer, computer system, etc. — unauthorized access, downloading/copying data, introducing contaminants/viruses, disrupting or denying access, damaging systems, or assisting unauthorized access without permission of the owner. | **Civil liability:** Liable to pay damages by way of compensation to the affected person (no imprisonment under Section 43 alone; escalates to Section 66 if dishonest/fraudulent intent is present). | Written academic authorization covers only the owned, isolated lab replica; no-DoS, no-malware, and no-exfiltration rules prevent damage or unauthorized copying. |
| **Section 66** | Computer-related offences — committing any act referred to in Section 43 dishonestly or fraudulently. | Imprisonment up to **3 years**, or fine up to **₹5,00,000**, or **both**. | Transparent, good-faith academic intent, logged commands, predefined 1-week window, and strict isolation prevent dishonest or unauthorized conduct. |
| **Section 66B** | Dishonestly receiving or retaining any stolen computer resource or communication device, knowing or having reason to believe it is stolen. | Imprisonment up to **3 years**, or fine up to **₹1,00,000**, or **both**. | Only legitimate, institution-approved/self-built lab replica images and synthetic datasets are used; unauthorized or leaked data/software is prohibited. |
| **Section 66C** | Identity theft — fraudulent or dishonest use of another person's electronic signature, password, or other unique identification feature. | Imprisonment up to **3 years** and fine up to **₹1,00,000**. | Testing uses solely designated synthetic test credentials inside the lab; harvesting, replaying, or misusing real credentials/identities is strictly forbidden. |
| **Section 66D** | Cheating by personation using a computer resource or communication device (e.g., phishing, spoofing, impersonation to defraud). | Imprisonment up to **3 years** and fine up to **₹1,00,000**. | Social engineering, phishing, email/identity spoofing, and impersonation of hospital staff, patients, or faculty are completely prohibited. |
| **Section 66E** | Violation of privacy — intentionally or knowingly capturing, publishing, or transmitting images of a person's private area without consent. | Imprisonment up to **3 years**, or fine up to **₹2,00,000**, or **both**. | Zero real persons, cameras, or personal/clinical media are involved; only synthetic server configurations and application interfaces are examined. |
| **Section 66F** | Cyber terrorism — acts threatening unity, integrity, security, or sovereignty of India, denying access or penetrating restricted systems, or introducing contaminants causing injury, death, or damage to critical infrastructure (including healthcare). | Imprisonment extending up to **imprisonment for life**. | Strict air-gapped/host-only isolation prevents any contact with real healthcare systems or critical information infrastructure; destructive payloads and disruption are strictly barred. |

*Additional Context:* Real-world healthcare organizations in India also handle sensitive personal data subject to heightened privacy obligations under applicable Indian data protection frameworks (including the Digital Personal Data Protection Act, 2023). The SentryCare assessment eliminates real-data risk entirely by operating solely on synthetic replica records.

### 7.2 CERT-In Directions (No. 20(3)/2022-CERT-In, dated 28 April 2022 — Section 70B(6), IT Act, 2000)

In alignment with the binding cybersecurity directions issued by the **Indian Computer Emergency Response Team (CERT-In)** under sub-section (6) of Section 70B of the Information Technology Act, 2000, the following operational controls are observed as compliance standards for this engagement:

1. **6-Hour Mandatory Incident Reporting:** Any reportable cybersecurity incident detected on real, campus, or external infrastructure (such as unauthorized intrusion, ransomware, data leak, website defacement, or targeted scanning affecting production systems) must be reported by the responsible institutional Point of Contact to CERT-In within **6 hours** of noticing it or being brought to notice (via `incident@cert-in.org.in` or CERT-In's official reporting channels). *Controlled, authorized tests contained solely inside the isolated offline replica do not constitute a production incident unless scope isolation is breached.*
2. **180-Day Rolling Log Retention (Within India):** ICT system logs, authentication logs, firewall logs, and audit trails are required to be enabled and retained securely for a rolling period of **180 days** within Indian jurisdiction. Within Task 1 (`checklist.md`), the SentryCare lab replica is explicitly audited against this 180-day log-retention benchmark, and engagement logs are retained locally in India for academic verification.
3. **NTP Clock Synchronization:** System clocks of the assessment VM and target replica VMs must be synchronized to Network Time Protocol (NTP) servers of the **National Informatics Centre (NIC)** or **National Physical Laboratory (NPL)** (or a verifiable time source traceable to them in **IST / UTC+05:30**) prior to snapshot isolation, ensuring accurate forensic correlation of audit logs and evidence timestamps.
4. **Evidence Preservation & Cooperation:** In the event of an accidental boundary breach or escalation event, volatile and disk logs must be preserved unaltered and made available to SIMATS Engineering IT and, where legally applicable, to CERT-In upon lawful request.
5. **Designated Point of Contact:** Institutional incident coordination and CERT-In liaison remain strictly under the authority of the SIMATS Engineering Lab Administrator / Course Faculty Coordinator; the candidate will not submit unauthorized external disclosures.

---

## 8. Declaration & Acknowledgement

By signing or submitting this document for ITA1424 Ethical Hacking (Assignment 1 — CO1), the candidate affirms that they have read, understood, and agree to strictly abide by all scope limits, prohibitions, safety controls, Indian IT Act 2000 obligations, and CERT-In guidelines specified in this Rules of Engagement.

| Role | Name & Affiliation | Date | Status |
| :--- | :--- | :--- | :--- |
| Candidate / Authorized Tester | Purushothaman V (Reg No: 192511064), SIMATS Engineering | 30 December 2026 | Signed Electronically — Committed to RoE |
| Course Faculty Reviewer | Course Faculty Coordinator, ITA1424 Ethical Hacking, SIMATS Engineering | 30 December 2026 | Submitted for Academic Acknowledgement |
