# ITA1424 Ethical Hacking — Assignment 1 Report

## Cover Page & Submission Details

| Field | Detail |
| :--- | :--- |
| **Course** | ITA1424 — Ethical Hacking |
| **Assignment** | Assignment 1 (CO1) — Vulnerability Identification, Recon & Prioritization |
| **Institution** | SIMATS Engineering (Saveetha Institute of Medical and Technical Sciences) |
| **Student Name** | Purushothaman V |
| **Registration Number** | 192511064 |
| **Target Environment** | SentryCare Multi-Specialty Hospital (Krishnagiri) — Isolated Lab Replica (`192.168.56.0/24`) |
| **Assessment Window** | 30 December 2026, 00:00 IST – 06 January 2027, 23:59 IST (1-Week / 7-Day Window) |
| **Daily Permitted Hours** | 08:00 IST – 22:00 IST (per `RoE.md`) |
| **Authorized Companion Documents** | `RoE.md` (`ROE-ITA1424-A1-192511064`), `checklist.md` (`CHK-ITA1424-A1-192511064`), `vuln_pipeline.sh`, `sentrycare-marker-check.yaml` |
| **Submission Data Status** | **All unverified VM outputs, timings, counts, CVSS/EPSS estimates, and rankings are tagged `BASELINE ESTIMATE - REPLACE AFTER LAB RUN`.** |

---

## Mark Sheet Summary Table (Tasks 1–10 — Total: 50 Marks)

| Task | Title | Max Marks | Key Artifact / Cross-Reference | Lab Data Status | Marks Awarded (Faculty) |
| :---: | :--- | :---: | :--- | :--- | :---: |
| **Task 1** | Approaches to Vulnerability Identification | **4** | `checklist.md` (`CIS-01`–`CIS-10`), `vuln_pipeline.sh` | `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` | — |
| **Task 2** | Passive, Semi-Passive and Active Reconnaissance | **5** | `RoE.md`, `osint_seed/`, `dig`, `curl`, `nmap` | `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` | — |
| **Task 3** | OSINT and Social-Engineering-Aware Footprinting Tools | **4** | Dorks, Maltego CE `.mtgx`, Recon-ng HTML | `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` | — |
| **Task 4** | Host and Port Discovery with Nmap | **5** | `-sT`, `-sS`, `-sU`, `-T2`/`-T3`/`-T4`, Wireshark pcap | `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` | — |
| **Task 5** | Service/Version Enumeration and Banner Grabbing | **4** | `nc`/`telnet`, `-sV`/`-A`, safe NSE, NVD CVEs | `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` | — |
| **Task 6** | Automated Vulnerability Scanners | **5** | Nessus, OpenVAS/GVM, Nuclei, `sentrycare-marker-check.yaml` | `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` | — |
| **Task 7** | Web-Application Vulnerability Scanning | **4** | Nikto, OWASP ZAP, manual proxy/DevTools | `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` | — |
| **Task 8** | Network Topology and Attack-Surface Mapping | **5** | `traceroute`/`mtr`, `nmap --traceroute -O`, passive pcap | `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` | — |
| **Task 9** | Integrated Vulnerability Assessment and Prioritization | **6** | Master table (`F-01`–`F-15`), CVSS / L×I / EPSS, Top-5 fixes | `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` | — |
| **Task 10** | Re-apply and Adapt the Vulnerability-Identification Methodology | **8** | Cloud portal + 10 infusion pumps (`MODIFY` Strategy B), AI triage | `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` | — |
| **Total** | **Assignment 1 (CO1) — Complete** | **50** | **`RoE.md` + `checklist.md` + `report.md` + Scripts + `evidence/`** | **Ready for Lab-Output Substitution** | **— / 50** |

---

## Expected Evidence Folder Index (`evidence/task1` – `evidence/task10`)

Create these folders locally on the encrypted assessment machine inside `ITA14_Ethical_Hacking_Assignment_1/` and place redacted outputs in each slot before final PDF export (never store real PHI or plaintext secrets; see `RoE.md` Section 5).

| Folder | Expected Evidence Files |
| :--- | :--- |
| **`evidence/task1/`** | `01_vm_isolation_check.png`, `02_checklist_cis01_to_cis10_notes.txt`, `03_vuln_pipeline_run_192.168.56.10.txt`, `04_vuln_pipeline_summary.txt`, `05_custom_app_idor_redacted.png` |
| **`evidence/task2/`** | `01_osint_whois_ct_seed.txt`, `02_pdfinfo_brochure.txt`, `03_dig_sentrycare_lab.txt`, `04_curl_headers_robots_sitemap.txt`, `05_openssl_brief_443.txt`, `06_nmap_active_footprint.txt` |
| **`evidence/task3/`** | `01_dork_offline_matches.txt`, `02_SentryCare_Lab_Task3.mtgx`, `03_maltego_graph_redacted.png`, `04_recon_ng_commands_log.txt`, `05_sentrycare_recon.html` |
| **`evidence/task4/`** | `01_t4_host_discovery.txt`, `02_t4_scan_sT.txt`, `03_t4_scan_sS.txt`, `04_t4_scan_sU.txt`, `05_t4_sS_T2_T3_T4_timings.txt`, `06_t4_sS_syn_rst.pcapng`, `07_wireshark_syn_rst_redacted.png`, `08_t4_udp_strategy.txt` |
| **`evidence/task5/`** | `01_manual_banners_nc_telnet.txt`, `02_t5_nmap_sV.txt`, `03_t5_nmap_A_web.txt`, `04_t5_nse_ftp_https_tomcat.txt`, `05_t5_nse_ssh_smb_mysql.txt`, `06_searchsploit_nvd_lookup.txt`, `07_dpkg_backport_check.txt` |
| **`evidence/task6/`** | `01_t6_nessus_sentrycare.csv`, `02_t6_nessus_summary.pdf`, `03_t6_openvas_sentrycare.csv`, `04_t6_openvas_summary.pdf`, `05_t6_nuclei.txt`, `06_t6_nuclei.jsonl`, `07_nuclei_custom_template_validate_debug.txt`, `08_htop_cpu_ram_and_256kbit_note.png` |
| **`evidence/task7/`** | `01_t7_nikto_app.txt`, `02_t7_nikto_ssl.txt`, `03_t7_zap_baseline.html`, `04_t7_zap_report.html`, `05_t7_manual_proxy_notes.md`, `06_devtools_cookies_storage_redacted.png`, `07_logic_past_date_neg_id_redacted.png` |
| **`evidence/task8/`** | `01_vm_adapters_ground_truth.png`, `02_traceroute_mtr_outputs.txt`, `03_t8_discovery.txt`, `04_t8_nmap_topo.txt`, `05_t8_passive_bcast.pcap`, `06_t8_fallback_Pn.txt`, `07_topology_diagram_final.png` |
| **`evidence/task9/`** | `01_master_findings_dedup.csv`, `02_cvss_li_epss_calculations.csv`, `03_nvd_epss_references.txt`, `04_top5_remediation_tracking.txt`, `05_vm_snapshot_revert_confirmation.png` |
| **`evidence/task10/`** | `01_roe_track1_track2_addendum_notes.md`, `02_cloud_staging_headers_config_check.txt`, `03_iomt_emulator_passive_bcast.pcap`, `04_single_unit_bench_test_notes.txt`, `05_ai_triage_human_verification_log.txt` |

---

## Cross-Document Review Check (`report.md` vs. `RoE.md` & `checklist.md`)

| Review Check | Result | Detail |
| :--- | :---: | :--- |
| **Candidate & Course Metadata** | **PASS** | `Purushothaman V`, `192511064`, `SIMATS Engineering`, `ITA1424 — Ethical Hacking` match across `RoE.md`, `checklist.md`, and `report.md`. |
| **Document ID Cross-References** | **PASS** | `ROE-ITA1424-A1-192511064` and `CHK-ITA1424-A1-192511064` both referenced consistently in the Cover Page above. |
| **Assessment Window & Hours** | **PASS** | `30 December 2026 – 06 January 2027` (`08:00–22:00 IST`) matches `RoE.md` and Task 9's 7-day budget. |
| **In-Scope IP Consistency** | **PASS** | Exact same IP set (`192.168.56.0/24`, `.10`, `.20`, `.30`, `.40`, `.100`) appears in `RoE.md` and `report.md` (with Task 10 properly flagging new cloud/pump assets as outside original scope until Track 1/2 addendum). |
| **CIS Control Cross-References** | **PASS** | All 10 controls (`CIS-01` through `CIS-10`) defined in `checklist.md` are referenced accurately in `report.md`. |
| **Safety, IT Act 2000 & CERT-In Alignment** | **PASS** | No DoS, no brute-force, no exploit triggers, and no data exfiltration anywhere in Tasks 1–10; Sections 43, 66, 66B–66F and CERT-In 6-hour/180-day/NTP rules match `RoE.md`. |
| **Total Marks Verification** | **PASS** | `4 + 5 + 4 + 5 + 4 + 5 + 4 + 5 + 6 + 8 = 50 Marks` exact. |
| **Bracketed Placeholder Check** | **PASS** | Zero leftover template placeholders (`TODO`, `TBD`, `FIXME`, `XXX`, `PLACEHOLDER`) in `report.md`, `RoE.md`, `checklist.md`, or `sentrycare-marker-check.yaml`. Only literal command syntax remains: Task 2 `grep` regex `[a-z0-9._-]` and Task 6 Bash redirection `>`. |
| **Unverified Numbers Tagging** | **PASS** | All unverified VM counts, timings, banners, CVSS/EPSS estimates, and rankings across Tasks 1–10 remain explicitly tagged `BASELINE ESTIMATE - REPLACE AFTER LAB RUN`. |
| **Open Item Before Final PDF Submission** | **Action Pending** | Execute lab VM commands, populate `evidence/task1/`–`evidence/task10/`, update `checklist.md` from `Pending Verification` to `PASS`/`FAIL`, replace baseline estimates with real output, and revert snapshots by `06 Jan 2027`. |

---

## Task 1: Approaches to Vulnerability Identification (4 Marks)

| Field | Detail |
| :--- | :--- |
| Student Name | Purushothaman V |
| Registration Number | 192511064 |
| Institution | SIMATS Engineering |
| Course | ITA1424 — Ethical Hacking |
| Target Environment | SentryCare Multi-Specialty Hospital (Krishnagiri) — Isolated Lab Replica (`192.168.56.0/24`) |
| Assessment Window | 30 December 2026 – 06 January 2027 (IST) |
| Companion Files | `RoE.md` (Scope & Legal Compliance), `checklist.md` (10-Item CIS-Style Audit), `vuln_pipeline.sh` (Defensive Wrapper Script) |
| Data Status Notice | **All detection counts and rates below are `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` until real VM command output is pasted in.** |

---

## 1. Purpose and Lab Scope Note

This task compares three common ways of finding vulnerabilities on the **SentryCare Multi-Specialty Hospital isolated lab replica** (`192.168.56.0/24`):

- **(A) Manual / Ad-Hoc Review**
- **(B) Checklist-Based Manual Audit** (using `checklist.md`)
- **(C) Automated Vulnerability-Identification Pipeline** (using `vuln_pipeline.sh`)

Every check stays strictly inside the local host-only subnet defined in `RoE.md`. No Denial-of-Service tests, brute-force attacks, destructive exploits, or data downloads are used. Outdated services such as `vsftpd 2.3.4` are checked by banner and version only—never triggered with an exploit payload.

---

## 2. Seeded Ground-Truth Vulnerability Inventory (10 Flaws)

To measure detection coverage and false-positive rate fairly, the lab replica uses a fixed baseline of **10 seeded ground-truth vulnerabilities** spread across the four replica target VMs (`192.168.56.10`–`.40`).

| ID | Target VM | Port / Service | Seeded Vulnerability Description | Severity | Has Public Signature? |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `GT-01` | `192.168.56.10` | `21/tcp` FTP | Outdated `vsftpd 2.3.4` daemon running (known vulnerable legacy version; banner check only, no exploit run) | Critical | Yes (CVE / banner) |
| `GT-02` | `192.168.56.10` | `21/tcp` FTP | Anonymous FTP login enabled allowing unauthenticated directory listing | High | Yes (NSE / protocol check) |
| `GT-03` | `192.168.56.20` | `445/tcp` SMB | SMB message signing disabled / not required on internal file share | Medium | Yes (NSE / config check) |
| `GT-04` | `192.168.56.10` | `8080/tcp` HTTP | Default Apache Tomcat Manager credentials active on lab replica | Critical | Partial (auth check needed) |
| `GT-05` | `192.168.56.10` | `443/tcp` HTTPS | Missing HTTP security headers (`HSTS`, `CSP`, `X-Frame-Options`, `X-Content-Type-Options`) | Medium | Yes (header check) |
| `GT-06` | `192.168.56.10` | `443/tcp` HTTPS | Legacy TLS 1.0 and TLS 1.1 still enabled alongside TLS 1.2 | High | Yes (cipher scan) |
| `GT-07` | `192.168.56.20` | `22/tcp` SSH | `PermitRootLogin yes` and `PasswordAuthentication yes` left enabled in `sshd_config` | High | Config-only (authenticated) |
| `GT-08` | `192.168.56.30` | `3306/tcp` DB | Outdated database service exposed on lab network interface instead of localhost only | High | Yes (port / banner check) |
| `GT-09` | `192.168.56.40` | OS / Logging | System clock not synced to NIC/NPL NTP (IST) and log retention set under 180 days (CERT-In 2022 gap) | Medium | Config-only (internal OS) |
| `GT-10` | `192.168.56.10` | `443/tcp` Custom App | In-house appointment portal allows horizontal IDOR on `/appointments/view?id=` between two synthetic accounts | Critical | **No (custom app logic)** |

---

## 3. Implementation Summary of Approaches (A), (B), and (C)

### (A) Manual / Ad-Hoc Review

In this approach, I inspect the replica VMs informally from `kali-auditor-192511064` (`192.168.56.100`) without following a fixed checklist or running an automated script pipeline:

- Browse the patient portal (`https://192.168.56.10`) and Tomcat page (`http://192.168.56.10:8080`) manually to see what loads.
- Try a single obvious default credential pair on the Tomcat lab login.
- Run quick manual checks such as `curl -skI https://192.168.56.10` for headers, `ftp 192.168.56.10` for banner and anonymous login, and a quick look at `/etc/ssh/sshd_config` on `192.168.56.20`.
- Write free-form notes of whatever stands out first.

In practice, this is fast to start and good for noticing obvious issues right away, but easy to lose track of what was checked and easy to miss quieter infrastructure settings (like SMB signing, TLS versions, database binding, or log retention).

### (B) Checklist-Based Manual Audit (Referencing `checklist.md`)

In this approach, I work systematically row by row through the **10-item CIS-style manual audit** defined in `checklist.md` (`CIS-01` through `CIS-10`):

- Verify privileged/default accounts (`CIS-01`), password/MFA policy (`CIS-02`), host-only isolation and firewall rules (`CIS-03`), OS and software patch levels (`CIS-04`), TLS and SSH hardening (`CIS-05`), storage/secret hygiene (`CIS-06`), audit logging with NIC/NPL NTP sync and 180-day retention (`CIS-07`), HTTP headers and session cookie flags (`CIS-08`), host permissions and running services (`CIS-09`), and snapshot/incident readiness (`CIS-10`).
- Record exact `PASS` or `FAIL` status plus redacted command excerpts for each item in `checklist.md`.
- Keep all commands read-only and non-destructive, matching `RoE.md`.

Because every control has a written pass condition, two students following `checklist.md` should arrive at almost the same results. It catches internal OS and compliance flaws (`GT-07`, `GT-08`, `GT-09`) that unauthenticated network scanners miss, though a generic hardening checklist still does not test custom web application logic (`GT-10`).

### (C) Automated Vulnerability-Identification Pipeline (`vuln_pipeline.sh`)

To automate repeatable, low-noise checks without risking a DoS or breaking `RoE.md`, I prepared a simple defensive Bash wrapper script saved at `vuln_pipeline.sh` (intended to run on the Kali lab VM `192.168.56.100`).

Pipeline workflow inside `vuln_pipeline.sh`:

1. **Scope Guardrail:** Confirms the supplied target IP starts with `192.168.56.` (the isolated host-only subnet). It exits immediately if anyone passes a public or campus IP.
2. **Stage 1 — Gentle Port & Version Scan:** Runs `nmap -sV -T2 -Pn` against the lab's expected service ports (`21,22,80,443,445,3306,8080`) and saves output to a timestamped folder under `results/`. Timing template `-T2` keeps traffic polite and avoids overloading the replica.
3. **Stage 2 — Safe Read-Only NSE Checks:** Runs only non-intrusive scripts (`ftp-anon`, `smb2-security-mode`, `ssl-enum-ciphers`, `http-security-headers`). No exploit, `dos`, `vuln-exploit`, or `brute` categories are allowed.
4. **Stage 3 — HTTP Header Snapshot:** Saves raw response headers with `curl -skI --max-time 5` for both ports `443` and `8080` so missing security headers (`GT-05`) are logged cleanly.
5. **Stage 4 — Plain Text Summary:** Writes a concise `summary.txt` listing the scan timestamp (IST), target IP, detected open ports, and paths to the saved log files for manual verification.

This pipeline saves time when re-running scans across multiple VMs after patches or configuration fixes. However, because it stays unauthenticated and signature-driven, it produces occasional false positives (for example, version-banner warnings on backported packages) and cannot inspect internal OS policies (`GT-07`, `GT-09`) or custom web app logic (`GT-10`).

---

## 4. Comparison of Approaches (A), (B), and (C)

| Criterion | (A) Manual / Ad-Hoc Review | (B) Checklist-Based Manual Audit (`checklist.md`) | (C) Automated Pipeline (`vuln_pipeline.sh`) |
| :--- | :--- | :--- | :--- |
| **Coverage** | Low to medium; depends heavily on what the tester remembers to check | High for known OS, network, web, and compliance hygiene controls; misses custom app logic | Good for open ports, banners, TLS ciphers, anonymous FTP, and SMB signing; misses internal config and custom logic |
| **Speed** | Fast to start, inconsistent overall; easy to spend too long on one host | Slowest; inspecting 10 controls across multiple VMs takes careful manual work | Fastest for repeatable network-level scans across all four replica VMs |
| **Repeatability** | Low; notes and depth change each time a tester runs it | High; same 10 controls and pass/fail criteria every run | Very high; identical flags and output folders every run |
| **Documentation Effort** | Low upfront, high later when turning messy notes into a report | Moderate; structured table in `checklist.md` makes reporting straightforward | Low; script auto-saves timestamped logs and `summary.txt` (manual triage still needed) |
| **Skill Required** | Beginner to intermediate intuition; strong risk of blind spots for beginners | Intermediate; must understand config files, Linux/DB permissions, and CIS criteria | Beginner to intermediate to run the wrapper; intermediate to verify and eliminate false positives |

---

## 5. Evaluation Formulas and Ground-Truth Coverage Table

To compare all three approaches quantitatively against the 10 seeded vulnerabilities, I use these two formulas:

$$\text{Coverage \%} = \frac{\text{Seeded flaws detected}}{\text{Total seeded flaws}} \times 100$$

$$\text{False-Positive Rate \%} = \frac{\text{Non-real findings}}{\text{Total findings reported}} \times 100$$

Where:

$$\text{Total findings reported} = \text{Seeded flaws detected (TP)} + \text{Non-real findings (FP)}$$

### 5.1 Quantitative Comparison Table (BASELINE ESTIMATE - REPLACE AFTER LAB RUN)

**Status:** Every number in this section is a **BASELINE ESTIMATE - REPLACE AFTER LAB RUN**. Once the isolated VMs are scanned and audited, replace each count with real observed evidence and recalculate.

| Approach | Status Label | Total Seeded Flaws | Seeded Flaws Detected (TP) | Non-Real Findings (FP) | Total Findings Reported (TP + FP) | Coverage % | False-Positive Rate % |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **(A) Manual / Ad-Hoc Review** | `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` | 10 | 5 | 1 | 6 | 50.0% | 16.7% |
| **(B) Checklist-Based Manual Audit (`checklist.md`)** | `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` | 10 | 8 | 0 | 8 | 80.0% | 0.0% |
| **(C) Automated Pipeline (`vuln_pipeline.sh`)** | `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` | 10 | 6 | 2 | 8 | 60.0% | 25.0% |
| **Combined Reference (B + C Triage)** | `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` | 10 | 9 | 0 | 9 | 90.0% | 0.0% |

*Calculation check (baseline estimates):*
- **(A):** Coverage = `(5 / 10) × 100 = 50.0%`; False-Positive Rate = `(1 / 6) × 100 = 16.7%` (assumes 1 benign banner/status message is mistakenly noted as an issue).
- **(B):** Coverage = `(8 / 10) × 100 = 80.0%`; False-Positive Rate = `(0 / 8) × 100 = 0.0%` (direct config verification avoids guessing; misses `GT-03` SMB signing nuance if only firewall port checks are run and `GT-10` custom app logic).
- **(C):** Coverage = `(6 / 10) × 100 = 60.0%`; False-Positive Rate = `(2 / 8) × 100 = 25.0%` (assumes 2 unverified scanner warnings/version-banner hits turn out not to be real flaws after manual review).
- **Combined (B + C):** Detects `GT-01` through `GT-09` (`9 / 10 = 90.0%`) after manual triage removes the 2 false positives; only `GT-10` (custom app IDOR) remains unaddressed by standard tooling and baseline checklists.

### 5.2 Per-Vulnerability Detection Map (BASELINE ESTIMATE - REPLACE AFTER LAB RUN)

| ID | Short Name | (A) Ad-Hoc | (B) Checklist | (C) Automated | Reason / Lab Note |
| :--- | :--- | :---: | :---: | :---: | :--- |
| `GT-01` | Outdated `vsftpd 2.3.4` | Detected | Detected | Detected | Visible directly in FTP banner (`21/tcp`) |
| `GT-02` | Anonymous FTP enabled | Detected | Detected | Detected | Caught by manual login test and `ftp-anon` NSE |
| `GT-03` | Weak SMB signing | Missed | Missed | Detected | Easy to skip manually; flagged by `smb2-security-mode` |
| `GT-04` | Default Tomcat credentials | Detected | Detected | Missed | Unauthenticated pipeline skips login probes per RoE |
| `GT-05` | Missing HTTP security headers | Detected | Detected | Detected | Seen in `curl -I`, `CIS-08`, and `http-security-headers` |
| `GT-06` | Legacy TLS 1.0 / 1.1 | Missed | Detected | Detected | Skipped in ad-hoc browsing; caught by `CIS-05` and `ssl-enum-ciphers` |
| `GT-07` | SSH root + password login | Detected | Detected | Missed | Needs internal `sshd_config` inspection |
| `GT-08` | Outdated DB exposed (`3306`) | Missed | Detected | Detected | Caught by `CIS-03`/`CIS-04` and port/banner scan |
| `GT-09` | NTP drift & short log retention | Missed | Detected | Missed | Internal OS/CERT-In check covered by `CIS-07` |
| `GT-10` | Custom app IDOR (no signature) | Missed | Missed | Missed | No public CVE or generic checklist item covers custom app routes |

*Note: All entries in Section 5.2 are `BASELINE ESTIMATE - REPLACE AFTER LAB RUN`.*

---

## 6. Vulnerability Assessment vs. Penetration Testing vs. Security Audit

These three terms are often mixed up in class discussions, so this table compares them directly and shows where (A), (B), and (C) belong.

| Aspect | Vulnerability Assessment (VA) | Penetration Testing (PT) | Security Audit |
| :--- | :--- | :--- | :--- |
| **Primary Goal** | Identify, list, and rank known weaknesses and misconfigurations across systems | Actively prove whether weaknesses can be chained or exploited to achieve a concrete impact (e.g., unauthorized access) | Check whether systems, configs, and records comply with a formal standard, policy, or law (e.g., CIS Controls, CERT-In 2022, IT Act) |
| **Depth** | Broad and shallow-to-medium; checks exposure without destructive exploitation | Narrower and deeper; simulates realistic attacker behavior inside written RoE boundaries | Broad and evidence-driven; inspects configurations, logs, permissions, snapshots, and documentation |
| **Typical Output** | Ranked list of candidate flaws, CVSS/severity ratings, and remediation advice | Proof-of-concept steps showing real exploitability, attack path, business risk, and fixes | Formal `PASS`/`FAIL` compliance report with control mappings, evidence, and corrective actions |
| **Risk to Target** | Low (passive/gentle scanning and read-only checks) | Moderate (requires careful RoE limits to prevent downtime or data loss) | Very low (mostly read-only inspection and documentation review) |
| **Where A, B, and C Fit** | **(C) Automated Pipeline** is core VA; **(A) Ad-Hoc Review** acts as an informal mini-VA | None of A, B, or C alone is a full PT; controlled manual PoC follow-up (Phase 3 of `RoE.md`) enters basic PT territory | **(B) Checklist-Based Manual Audit (`checklist.md`)** is a classic baseline Security Audit |

In short, **Task 1 focuses on Vulnerability Assessment and Security Audit** rather than aggressive Penetration Testing, which keeps the assignment safe, repeatable, and compliant with `RoE.md`.

---

## 7. Evaluation: Custom In-House Hospital Web App With No Signature (`GT-10`)

Imagine the SentryCare lab replica includes a custom in-house appointment web portal built specifically for the hospital. Suppose it has a horizontal authorization flaw (`GT-10`): a logged-in patient can change `/appointments/view?id=101` to `/appointments/view?id=102` and view another synthetic patient's appointment details. Because the app is custom-written, there is **no CVE number, no vendor advisory, and no scanner plugin signature** for it.

### How Each Approach Performs on `GT-10`

- **(A) Manual / Ad-Hoc Review:** Might catch it only by luck if the tester happens to create two accounts and tamper with URL parameters. Without a structured plan, most ad-hoc passes miss it.
- **(B) Checklist-Based Manual Audit (`checklist.md`):** Misses it under a standard infrastructure hardening checklist. Checks like `CIS-08` verify HTTP headers and cookie flags (`HttpOnly`, `Secure`, `SameSite`), which can all be `PASS` while the authorization bug still leaks another patient's record.
- **(C) Automated Pipeline (`vuln_pipeline.sh`):** Completely blind to it. Signature and banner tools (`nmap`, NSE scripts, basic header checks) know how to flag `vsftpd 2.3.4` or missing `HSTS`, but they cannot understand what `id=101` versus `id=102` means or who owns each appointment.

### Corrective Recommendation

To catch custom-app flaws without violating `RoE.md`, I should pair the automated pipeline **(C)** and infrastructure checklist **(B)** with a **targeted manual web-application logic review** modeled on OWASP testing checks (for example, WSTG authorization tests):

1. Create two separate synthetic patient accounts (`patient_a` and `patient_b`) and one synthetic staff account.
2. Map each sensitive route (view appointment, download slip, edit profile, cancel booking).
3. While logged in as `patient_a`, request `patient_b`'s synthetic record ID through a browser or local intercepting proxy and confirm the server returns `403 Forbidden` or `404 Not Found` (not `200 OK`).
4. Where source code is available in the white-box lab, verify that every query enforces server-side ownership checks against the authenticated session user rather than trusting a URL parameter alone.

### Stated Limits

- Manual authorization and business-logic testing takes significantly more time and requires familiarity with how the custom app works.
- It depends on having valid synthetic accounts for every role; missing roles mean untested privilege boundaries.
- Even after combining (A), (B), (C), and targeted manual app testing, **zero findings never guarantees zero vulnerabilities**—subtle multi-step workflow flaws or unvisited routes can still remain hidden.
- Under `RoE.md`, testing stops at confirming the flaw with a single synthetic record check; real hospital data, automated fuzzing floods, or external systems are strictly off-limits.

---

## 8. Post-Lab Replacement Checklist (Before Final Submission)

1. Run `vuln_pipeline.sh` inside `kali-auditor-192511064` (`192.168.56.100`) against each target VM (`192.168.56.10`–`.40`).
2. Complete all 10 rows in `checklist.md` and update its `PASS`/`FAIL` scorecard with redacted evidence.
3. Replace every `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` entry in Section 5.1 and Section 5.2 with actual TP, FP, Coverage %, and False-Positive Rate % values derived from your VM output.
4. Revert all lab VMs to their clean pre-assessment snapshots on or before `06 January 2027` as required by `RoE.md`.


---

## Task 2: Passive, Semi-Passive and Active Reconnaissance (5 Marks)

| Field | Detail |
| :--- | :--- |
| Student Name | Purushothaman V |
| Registration Number | 192511064 |
| Institution | SIMATS Engineering |
| Course | ITA1424 — Ethical Hacking |
| Target Public-Facing Replica | `sentrycare.lab` (`192.168.56.10`, isolated host-only replica; internal DNS lab server `192.168.56.40`) |
| Assessment Window | 30 December 2026 – 06 January 2027 (IST) |
| Data Status Notice | **All sample outputs, counts, and revealed entries below are `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` until real VM command output is pasted in.** |

---

## 1. Scope Note for Task 2

In a real hospital assessment, passive OSINT uses public internet sources (WHOIS, certificate transparency logs, search engines, public PDFs). Because our **SentryCare Multi-Specialty Hospital** target is an **isolated offline lab replica** (`192.168.56.0/24`) with no real domain on the public internet, I simulate public OSINT strictly using local mirrored lab records stored inside `kali-auditor-192511064` (`192.168.56.100`). I do not query or scan any real hospital website or public domain.

All semi-passive and active commands target only the replica's simulated public-facing host (`sentrycare.lab` / `192.168.56.10`) and lab DNS server (`192.168.56.40`), following `RoE.md` (polite timing, no DoS, no brute-force, no data exfiltration).

---

## 2. Commands, Workflow Steps, and Recon Timeline

### (A) Passive OSINT (Zero Packets Sent to Target)

Goal: Collect publicly exposed background information **without touching `192.168.56.10` directly**.

Workflow steps inside `kali-auditor-192511064`:

1. Inspect cached lab WHOIS/registration fixture and simulated certificate-transparency log saved in the local OSINT folder:
   ```bash
   cat ./osint_seed/sentrycare_whois_sample.txt
   cat ./osint_seed/sentrycare_ct_log_sample.txt
   ```
2. Search synthetic public brochures or job postings copied into the local seed folder for email patterns, staff names, and technology hints:
   ```bash
   grep -Eio '([a-z0-9._-]+@sentrycare\.lab)' ./osint_seed/public_docs/
   grep -Eio '(Apache|Tomcat|vsftpd|Linux|OpenSSL|MySQL|MariaDB)' ./osint_seed/public_docs/
   ```
3. Extract readable metadata (author, creator tool, creation date) from a synthetic hospital brochure PDF:
   ```bash
   pdfinfo ./osint_seed/public_docs/sentrycare_brochure.pdf
   ```
4. *Real-world equivalent note (not executed against any live hospital):* outside an air-gapped lab, analysts use public sources such as `whois`, `crt.sh`, cached DNS databases, or `theHarvester` against explicitly authorized client domains only.

### (B) Semi-Passive Reconnaissance (Normal-Looking Light Traffic)

Goal: Gather extra context using **routine requests that look like ordinary visitor traffic or normal DNS lookups**, without running port scanners or malformed probes.

Workflow steps directed at `sentrycare.lab` (`192.168.56.10` / local DNS `192.168.56.40`):

1. Run standard DNS queries for common records against the isolated lab DNS server:
   ```bash
   dig @192.168.56.40 sentrycare.lab A +short
   dig @192.168.56.40 sentrycare.lab MX +short
   dig @192.168.56.40 sentrycare.lab TXT +short
   dig @192.168.56.40 portal.sentrycare.lab A +short
   ```
2. Fetch ordinary public web resources like any normal browser would (`robots.txt`, `sitemap.xml`, and main response headers):
   ```bash
   curl -skI --max-time 5 https://sentrycare.lab/
   curl -sk --max-time 5 https://sentrycare.lab/robots.txt
   curl -sk --max-time 5 https://sentrycare.lab/sitemap.xml
   ```
3. Read the server's public TLS certificate and negotiated TLS details using a single normal handshake:
   ```bash
   openssl s_client -connect 192.168.56.10:443 -servername sentrycare.lab -brief
   ```
   This prints the negotiated TLS version, cipher, and certificate summary cleanly in one normal connection.

4. View the homepage and Contact Us page once in the browser to note synthetic staff contacts, department names, and any footer version string.

### (C) Active Footprinting (Direct Probing of the Lab Host)

Goal: Directly probe `192.168.56.10` to map **open ports, live services, exact software versions, TLS cipher lists, and misconfigurations**. This clearly creates abnormal log entries on firewalls, IDS, and server logs.

Workflow steps strictly inside `192.168.56.0/24` (same safe posture as `vuln_pipeline.sh`):

1. Check host reachability and local routing hop count:
   ```bash
   ping -c 3 192.168.56.10
   traceroute -n 192.168.56.10
   ```
2. Run polite TCP service and version discovery on scoped ports only:
   ```bash
   nmap -sV -T2 -Pn -p 21,22,80,443,445,3306,8080 192.168.56.10
   ```
3. Run safe, read-only NSE checks for anonymous FTP, TLS protocols/ciphers, and security headers (no exploit, `dos`, or `brute` scripts):
   ```bash
   nmap -T2 -Pn -p 21,443,8080 --script ftp-anon,ssl-enum-ciphers,http-security-headers 192.168.56.10
   ```
4. Capture the raw FTP banner gently and close the session right away (never trigger `vsftpd 2.3.4` backdoor):
   ```bash
   printf 'QUIT\r\n' | nc -nv -w 3 192.168.56.10 21
   ```
5. Check whether the replica exposes a Tomcat Manager login page on port `8080` using a single header request:
   ```bash
   curl -sI --max-time 5 http://192.168.56.10:8080/manager/html
   ```

### 2.1 Recon Timeline Table (BASELINE ESTIMATE - REPLACE AFTER LAB RUN)

**Status:** Sample observations and revealed counts below are **BASELINE ESTIMATE - REPLACE AFTER LAB RUN**.

| Step | Mode | Suggested Order / Lab Time (IST) | Command / Action | Expected Finding Revealed | Status Label |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | (A) Passive | T+00 to T+10 min | Read local WHOIS & CT-log seed files | Lab domain owner label, simulated subnet hint (`192.168.56.0/24`), 3–4 listed hostnames | `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` |
| 2 | (A) Passive | T+10 to T+20 min | `grep` & `pdfinfo` on synthetic public brochures | 3–5 synthetic staff emails/names, PDF authoring software, mentions of portal tech stack | `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` |
| 3 | (B) Semi-Passive | T+20 to T+30 min | `dig @192.168.56.40` (A, MX, TXT records) | Resolves `sentrycare.lab` and `portal.sentrycare.lab` to `192.168.56.10`; mail/TXT lab clues | `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` |
| 4 | (B) Semi-Passive | T+30 to T+40 min | `curl` headers, `robots.txt`, `sitemap.xml` | Web server banner, missing security headers, hidden/disallowed routes like `/admin` or `/appointments/` | `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` |
| 5 | (B) Semi-Passive | T+40 to T+45 min | `openssl s_client -brief` + browser contact page | Certificate SANs (subdomains), negotiated TLS version, synthetic support email/role names | `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` |
| 6 | (C) Active | T+45 to T+55 min | `ping -c 3` & `traceroute -n` | Confirms `192.168.56.10` is live, 1 hop away on isolated host-only interface | `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` |
| 7 | (C) Active | T+55 to T+70 min | `nmap -sV -T2` on scoped ports | Maps open TCP ports (`21`, `443`, `8080` expected) with service version strings (`vsftpd 2.3.4`, web server, Tomcat) | `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` |
| 8 | (C) Active | T+70 to T+85 min | Safe NSE scripts, `nc` banner check, `curl -sI :8080` | Confirms anonymous FTP, TLS 1.0/1.1 acceptance, missing headers, and reachable Tomcat Manager path | `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` |

---

## 3. Comparison of Passive, Semi-Passive, and Active Reconnaissance

| Criterion | (A) Passive OSINT | (B) Semi-Passive Recon | (C) Active Footprinting |
| :--- | :--- | :--- | :--- |
| **Detectability (Firewall / IDS / Server Logs)** | **None on target.** Zero packets hit `192.168.56.10`; target logs record nothing. | **Very low.** Looks like routine DNS resolution and ordinary HTTP/TLS visitor logs. Rarely trips IDS alerts. | **High.** Repeated port probes, NSE checks, and raw banner connections stand out clearly in firewall, IDS, and daemon logs. |
| **Information Volume & Accuracy** | Broad context (emails, org layout, historical names), but may be **stale or incomplete**. | Moderate volume, **fresh and accurate** for public DNS, headers, cert SANs, and advertised web paths. | Highest technical precision for **live ports, running versions, TLS ciphers, and service behavior** right now. |
| **Speed** | Moderate to slow (depends on digging through documents and records manually). | Fast (a handful of DNS, `curl`, and TLS checks take minutes). | Fast for scanning scripts, plus extra time to stay polite (`-T2`) and manually review output. |
| **Legal Risk If Scope Were Misjudged** | **Lowest**, because no target system is touched—though scraping private data, stalking individuals, or retaining leaked credentials can still create privacy/IT Act issues. | **Low to moderate.** Usually resembles normal traffic, but unauthorized systematic harvesting of restricted endpoints can still raise policy or legal complaints. | **Highest.** Unauthorized port scanning or service probing of a real network can trigger Section 43 / 66 / 66F exposure, CERT-In 6-hour incident reporting, and hospital security lockouts. |

---

## 4. Findings Matrix Across Asset Types (BASELINE ESTIMATE - REPLACE AFTER LAB RUN)

**Status:** All expected counts and indicators in this table are **BASELINE ESTIMATE - REPLACE AFTER LAB RUN**.

| Asset / Information Type | (A) Passive OSINT | (B) Semi-Passive Recon | (C) Active Footprinting |
| :--- | :--- | :--- | :--- |
| **IP Ranges** | **Partial (Estimated: 1 subnet hint)** — e.g., lab range `192.168.56.0/24` noted in cached seed file; cannot prove which IPs are currently online. | **Partial (Estimated: 1–2 resolved IPs)** — maps specific DNS names (`sentrycare.lab`, `portal.sentrycare.lab`) to `192.168.56.10`. | **High (Estimated: 1 live host confirmed directly, up to 4 in subnet if swept)** — confirms active IPs, hop count, and reachable hosts. |
| **Subdomains** | **High (Estimated: 3–4 names)** — CT logs and archived docs reveal names such as `portal`, `appointments`, `mail`, or `admin.sentrycare.lab`. | **High (Estimated: 2–4 confirmed names)** — verified via DNS `A` lookups and TLS certificate Subject Alternative Names (SANs). | **Low to Medium** — discovers virtual hosts only when explicitly probed or exposed in HTTP redirects/banners. |
| **Employee Names / Emails** | **High (Estimated: 3–5 synthetic entries)** — extracted from cached brochures, PDF metadata, and sample job/contact archives. | **Medium (Estimated: 1–2 role contacts)** — found on public portal footer, Contact Us page, or certificate/TXT fields. | **Very Low (Estimated: 0–1 entries)** — active port scans do not normally expose staff directories unless an open service leaks usernames. |
| **Software Versions** | **Low to Medium (Estimated: 1–2 vague hints)** — brochures or job posts may mention general tech names (`Apache`, `Tomcat`, `Linux`) without exact patch levels. | **Medium (Estimated: 1–2 header/TLS clues)** — `Server` / `X-Powered-By` headers and `openssl` show web server info and negotiated TLS version. | **High (Estimated: 3–4 exact banners)** — `nmap -sV`, `nc`, and NSE capture exact strings such as `vsftpd 2.3.4`, TLS 1.0/1.1, and Tomcat version. |
| **Open Ports** | **None / Very Low (Estimated: 0 confirmed)** — passive records cannot prove a port is currently open. | **Very Low (Estimated: 2 standard ports implied: `80`/`443`)** — only ports contacted via normal browsing are touched. | **High (Estimated: 3–5 open ports on `192.168.56.10` from scoped set)** — directly identifies open TCP services such as `21`, `443`, `8080`. |

---

## 5. Reconnaissance vs. Footprinting vs. Scanning vs. Enumeration

These four steps sit on a spectrum from quiet background research to detailed direct inspection:

| Stage | Plain Definition / Goal | Typical Noise Level | Example Tools / Commands in This Lab | Where (A), (B), and (C) Fit |
| :--- | :--- | :--- | :--- | :--- |
| **1. Reconnaissance** | Broad early information gathering about the target organization, domains, staff, and general footprint—often without touching target servers. | None to very low | Cached WHOIS, CT-log records, `grep`, `pdfinfo`, normal browsing | **(A) Passive OSINT** sits completely here; **(B) Semi-Passive** overlaps the quiet edge. |
| **2. Footprinting** | Turning broad recon clues into a structured technical profile of the target (IPs, DNS layout, subdomains, public web paths, tech stack). | Low to moderate | `dig`, `curl -skI`, `robots.txt`, `openssl s_client`, `traceroute` | **(B) Semi-Passive** is light footprinting; **(C) Active Footprinting** completes the technical map with direct probes. |
| **3. Scanning** | Actively probing IP addresses and ports to discover live hosts, open TCP/UDP ports, OS hints, and listening service versions. | High (visible on IDS/firewall) | `ping`, `nmap -sV -T2 -Pn`, `vuln_pipeline.sh` Stage 1 | **(C) Active Footprinting** moves directly into scanning. |
| **4. Enumeration** | Pulling detailed, actionable data from open services found during scanning (shares, users, banners, anonymous folders, exact cipher lists, app routes). | High (logged by individual daemons) | `nmap --script ftp-anon,smb2-security-mode,ssl-enum-ciphers`, `nc` banner check, checking `/manager/html` | Deepest part of **(C) Active Footprinting** (done conservatively in this lab to stay inside `RoE.md`). |

In short, **(A)** is pure **reconnaissance**, **(B)** bridges **reconnaissance into light footprinting**, and **(C)** covers **active footprinting, scanning, and gentle read-only enumeration**.

---

## 6. Risk Evaluation: Live Hospital Network vs. Isolated Lab Replica

Running active footprinting commands (`nmap`, NSE scripts, banner grabs) on a **real multi-specialty hospital network** is completely different—technically, safely, and legally—from running the exact same commands on the **SentryCare isolated lab replica**.

### 6.1 Side-by-Side Risk Comparison

| Risk Dimension | Isolated Lab Replica (`192.168.56.0/24`) | Live Multi-Specialty Hospital Network |
| :--- | :--- | :--- |
| **Patient Safety & Availability** | **Zero clinical impact.** If a VM slows down or crashes, I revert the snapshot in seconds. | **Severe risk.** Legacy medical/IoMT devices, EHR servers, and patient monitors can hang or disconnect during active scans, risking delayed care or harm. |
| **Data Exposure / Privacy** | **Synthetic data only.** No real patient health information (PHI) or personal identity records exist. | **Real sensitive PHI/PII.** Accidental directory listing or misconfigured endpoint access could expose confidential patient records. |
| **Legal Authorization** | Written coursework authorization via `RoE.md` covering Purushothaman V (`192511064`) for 7 days. | Without explicit signed hospital authorization and tight maintenance windows, active probing is unauthorized access / disruption. |
| **Incident & SOC Response** | Local self-managed logs only; controlled learning review. | Triggers SOC alerts, IP blocks, law-enforcement escalation, and mandatory **CERT-In 6-hour incident reporting**. |

### 6.2 Legal & Regulatory Assessment (India)

#### Information Technology Act, 2000 (as amended by IT Amendment Act, 2008)

- **Section 43 (Civil Liability — Damage to Computer System):** Unauthorized access, downloading/copying data, disrupting services, or denying access on a live hospital network without the owner's permission makes the tester liable to pay **damages by way of compensation**—even if no file was intentionally deleted. In our lab, `RoE.md` authorization and synthetic-only isolation remove this breach risk.
- **Section 66 (Computer-Related Offences):** Performing any Section 43 act dishonestly or fraudulently turns civil liability into a criminal offence punishable by imprisonment up to **3 years**, or fine up to **₹5,00,000**, or **both**. Running unauthorized active scans on a hospital network outside written scope exposes a person to criminal investigation.
- **Section 66B (Receiving Stolen Computer Resource):** Dishonestly receiving or retaining stolen devices, leaked credentials, or copied hospital data carries up to **3 years** imprisonment, or fine up to **₹1,00,000**, or **both**. This applies if passive OSINT turns into keeping leaked/stolen hospital datasets rather than discarding/reporting them.
- **Section 66C (Identity Theft):** Fraudulent or dishonest use of another person's password, electronic signature, or unique ID feature carries up to **3 years** imprisonment and fine up to **₹1,00,000**. Trying harvested staff emails/passwords from OSINT against a live hospital portal would cross straight into Section 66C.
- **Section 66D (Cheating by Personation):** Using fake email domains, phishing pretexts, or impersonation of hospital staff/patients via computer resources carries up to **3 years** imprisonment and fine up to **₹1,00,000**. Social engineering is banned completely under `RoE.md`.
- **Section 66E (Violation of Privacy):** Intentionally capturing, publishing, or transmitting images of a person's private area without consent carries up to **3 years** imprisonment, or fine up to **₹2,00,000**, or **both**. On a live hospital network, unauthorized access to CCTV, imaging, or sensitive patient media carries severe privacy liability.
- **Section 66F (Cyber Terrorism):** Unlawfully penetrating restricted systems or disrupting/damaging **critical information infrastructure** (including major healthcare infrastructure supporting life-critical services) with intent to threaten national security or cause injury/death carries punishment extending up to **imprisonment for life**. Active probing that disrupts critical clinical operations on a live hospital network represents an extreme escalation risk—which is why real healthcare testing is strictly segregated, signed off, and often limited to cloned staging environments.

#### CERT-In Directions (28 April 2022, under Section 70B(6), IT Act, 2000)

- **6-Hour Incident Reporting:** Targeted scanning/probing of critical systems, unauthorized access attempts, and data leaks are reportable cybersecurity incidents. On a live hospital network, unexpected active footprinting forces the hospital's IT/security team to notify **CERT-In within 6 hours** of detection.
- **180-Day Log Retention (Within India):** Live hospitals must retain firewall, IDS, DNS, and server logs for a rolling **180 days** in India, meaning unauthorized active scans leave a long forensic trail tied back to the source IP.
- **NTP Time Synchronization:** Logs synced to NIC/NPL NTP servers (IST / UTC+05:30) allow precise timeline reconstruction matching every scan packet back to the exact second.

#### Internal Data-Protection Policy & Healthcare Governance

- **Data Minimization & Synthetic-Only Mandate:** Internal lab policy and `RoE.md` prohibit connecting to real hospital data, uploading raw captures outside the encrypted workspace, or keeping personal identifiers.
- **Broader Indian Data-Protection Context:** On a live Indian hospital, real patient and staff records trigger strict confidentiality, purpose-limitation, breach-notice, and security-safeguard expectations consistent with the **Digital Personal Data Protection Act, 2023** and institutional clinical privacy policies.
- **Conclusion:** Active footprinting should **always** be tested first in an isolated host-only replica (`192.168.56.0/24`) using written RoE approval. Live healthcare infrastructure must only be touched under formal executive sign-off, clinical safety exemptions (excluding sensitive IoMT devices), low-rate windows, and dedicated rollback plans.

---

## 7. Task 2 Post-Lab Replacement Steps

1. Prepare or inspect the local `./osint_seed/` archive inside `kali-auditor-192511064` for Phase (A) commands and save redacted outputs.
2. Execute Phase (B) (`dig`, `curl`, `openssl`) against `sentrycare.lab` (`192.168.56.10` / `192.168.56.40`) and confirm ordinary log entries.
3. Execute Phase (C) (`ping`, `traceroute`, polite `nmap -sV -T2`, safe NSE scripts, `nc` banner check) against `192.168.56.10`.
4. Replace every `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` row in Sections 2.1 and 4 with actual timestamps, counts, and redacted command snippets from the lab run.


---

## Task 3: OSINT and Social-Engineering-Aware Footprinting Tools (4 Marks)

| Field | Detail |
| :--- | :--- |
| Student Name | Purushothaman V |
| Registration Number | 192511064 |
| Institution | SIMATS Engineering |
| Course | ITA1424 — Ethical Hacking |
| Target Replica Domain | `sentrycare.lab` (`192.168.56.10` / isolated host-only subnet `192.168.56.0/24`) |
| Assessment Window | 30 December 2026 – 06 January 2027 (IST) |
| Data Status Notice | **All sample counts, module outputs, and graph references below are `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` until real lab exports are added.** |

---

## 1. Scope Note for Task 3

Because the **SentryCare Multi-Specialty Hospital** replica is offline and isolated inside `192.168.56.0/24`, live public search engines, external Maltego transform servers, and internet-facing Recon-ng API modules cannot reach `sentrycare.lab`—and must never be pointed at any real hospital domain. Below, I document the exact queries, transform workflow, and workspace commands for **(A) Search-engine OSINT dorks**, **(B) Maltego CE**, and **(C) Recon-ng**, paired with how each step is safely reproduced offline using our local `./osint_seed/` files and manual workspace imports inside `kali-auditor-192511064` (`192.168.56.100`).

---

## 2. Tool Workflows, Queries, and Commands

### (A) Search-Engine OSINT (Dork Strings)

Dorks combine search operators (`site:`, `filetype:`, `intitle:`, `inurl:`) to surface exposed documents, admin pages, and staff clues without sending direct scanner traffic to the target server.

| Operator Focus | Lab-Scoped Dork String (Not Run Against Real Hospitals) | What It Looks For | Expected Lab Seed Match (BASELINE ESTIMATE - REPLACE AFTER LAB RUN) |
| :--- | :--- | :--- | :--- |
| `site:` + `filetype:` | `site:sentrycare.lab filetype:pdf` | Published hospital brochures, schedules, or policy PDFs that leak author/metadata names | 2 synthetic PDFs (brochure + OPD schedule) |
| `site:` + `filetype:` | `site:sentrycare.lab filetype:xlsx OR filetype:csv "staff"` | Accidentally indexed spreadsheets containing employee emails, roles, or extensions | 1 synthetic `staff_roster.xlsx` file |
| `site:` + `intitle:` | `site:sentrycare.lab intitle:"index of"` | Open web directory listings exposing backup files or scripts | 1 open directory page on replica seed |
| `site:` + `intitle:` | `site:sentrycare.lab intitle:"Apache Tomcat"` | Exposed default Tomcat landing or manager console titles | 1 match pointing to port `8080` lab service |
| `site:` + `inurl:` | `site:sentrycare.lab inurl:login OR inurl:admin` | Authentication portals useful for scope verification or credential-phishing pretexts | 2 login URLs (portal + admin route) |
| `site:` + `inurl:` | `site:sentrycare.lab inurl:appointments` | Custom in-house patient workflow URLs (relates to `GT-10` in Task 1) | 1 route match (`/appointments/view`) |

*Offline lab mirror check inside `kali-auditor-192511064`:*

```bash
find ./osint_seed/public_docs -type f
grep -rniE "index of|Apache Tomcat|staff|appointments|login|admin" ./osint_seed/public_docs/
```

### (B) Maltego CE Graph Transforms

Maltego CE turns flat text clues into a visual link graph so analysts can follow relationships step by step. For this assignment, the planned transform chain is:

**`domain → DNS → email → person → server`**

Workflow steps (Maltego CE graph notes):

1. **Create Graph & Seed Root Entity:** Create a new graph named `SentryCare_Lab_Task3` and add a **Domain** entity set to `sentrycare.lab` (color/tag as `Lab Replica Only`).
2. **Step 1 — `domain → DNS`:**
   - Run DNS transforms (**To DNS Name — Using Name Schema**, **To Website**, **To DNS Name — MX / NS**) against `sentrycare.lab`.
   - *Offline replica note:* Because external Maltego transform servers cannot resolve `.lab`, import seeded records manually from `./osint_seed/dns_records.csv` using **Import Graph From Table**.
   - *Sample baseline graph output (`BASELINE ESTIMATE - REPLACE AFTER LAB RUN`):* 1 Domain node linked to 3 DNS Name nodes (`portal.sentrycare.lab`, `mail.sentrycare.lab`, `appointments.sentrycare.lab`).
3. **Step 2 — `DNS → email`:**
   - Pivot from the discovered domain/mail records using **To Email Addresses — Found on Website / WHOIS** (or seeded import from `./osint_seed/contacts.csv`).
   - *Sample baseline graph output (`BASELINE ESTIMATE - REPLACE AFTER LAB RUN`):* 3–4 synthetic Email Address nodes (e.g., `helpdesk@sentrycare.lab`, `it.admin@sentrycare.lab`, `hr@sentrycare.lab`).
4. **Step 3 — `email → person`:**
   - Run **To Person** / **To Alias** transforms (in the isolated lab, linked manually from synthetic brochure metadata rather than querying real people's social accounts).
   - *Sample baseline graph output (`BASELINE ESTIMATE - REPLACE AFTER LAB RUN`):* 2–3 synthetic Person nodes tied to role labels (`IT Coordinator`, `Front-Desk Lead`).
5. **Step 4 — `DNS / domain → server`:**
   - Pivot from DNS Name nodes using **To IP Address (DNS)** and **To Netblock / AS** to link back to server infrastructure.
   - *Sample baseline graph output (`BASELINE ESTIMATE - REPLACE AFTER LAB RUN`):* 1 primary web/portal IP node (`192.168.56.10`) plus related lab subnet note (`192.168.56.0/24`), showing shared infrastructure visually on the same canvas.
6. **Export Graph Artifact:** Save the graph file (`SentryCare_Lab_Task3.mtgx`) and export a PNG snapshot strictly inside the local encrypted assignment folder.

### (C) Recon-ng Workspace and Module Commands

Recon-ng v5 works like a modular console backed by an internal SQLite workspace database. Modules are installed from the marketplace, pointed at `SOURCE`, executed, and compiled into structured reports.

Commands inside `recon-ng` (no interactive prompt prefix shown, for clean copy-paste):

```text
workspaces create sentrycare_lab
db insert domains
# Enter domain: sentrycare.lab (notes: Isolated lab replica — RoE approved)

marketplace search domains-hosts
marketplace install recon/domains-hosts/certificate_transparency
marketplace install recon/domains-hosts/hackertarget
marketplace install recon/domains-contacts/whois_pocs
marketplace install reporting/html

modules load recon/domains-hosts/certificate_transparency
options set SOURCE sentrycare.lab
run

modules load recon/domains-hosts/hackertarget
options set SOURCE sentrycare.lab
run

modules load recon/domains-contacts/whois_pocs
options set SOURCE sentrycare.lab
run

# Offline lab replica seeding (used instead of live external APIs when air-gapped)
db insert hosts
db insert contacts

show domains
show hosts
show contacts

modules load reporting/html
options set CREATOR Purushothaman_V
options set CUSTOMER SentryCare_Lab_Replica
options set FILENAME ./results/sentrycare_recon.html
run
```

*Sample baseline workspace counts (`BASELINE ESTIMATE - REPLACE AFTER LAB RUN`):* `1` domain (`sentrycare.lab`), `3` hosts (`sentrycare.lab`, `portal.sentrycare.lab`, `mail.sentrycare.lab` mapped to `192.168.56.10` / `.40`), `3` synthetic contacts, compiled into `./results/sentrycare_recon.html`.

---

## 3. Comparison of (A) Search Dorks, (B) Maltego CE, and (C) Recon-ng

| Criterion | (A) Search-Engine OSINT (Dorks) | (B) Maltego CE | (C) Recon-ng |
| :--- | :--- | :--- | :--- |
| **Entity Breadth** | Broad across **unstructured web content** (PDFs, spreadsheets, page titles, login URLs, open directories), weak on structured infra links | Strong across **typed entities and relationships** (domains, DNS, emails, people, IPs, netblocks, aliases) | Strong for **structured infrastructure and contact records** (domains, hosts, IPs, contacts, ports, credentials tables) |
| **Pivoting Ease** | Manual; analyst must copy each hit into a new search query by hand | **Best visually;** right-click any node to chain multi-hop transforms across the whole graph | Good for **scripted/batch pivoting** via database tables and module `SOURCE` queries, though no visual graph |
| **Time Taken** | Quick for 5–6 targeted dorks; slow to deduplicate dozens of search result pages | Fast to build small graphs; slows down manually when sorting dense clusters or importing offline CSVs | Fast once workspace and modules are set up; very repeatable across re-runs |
| **Client-Report Readability** | Low on its own (raw URL screenshots and copy-pasted notes need manual cleanup) | Good for **executive/visual storytelling** showing links in one slide, but cluttered for large inventories | **Best for tabular deliverables;** `reporting/html` outputs clean, structured, deduplicated HTML/CSV tables |

---

## 4. Unique-Finding Analysis (What Each Tool Surfaces Alone)

| Tool | Unique Finding Example (`BASELINE ESTIMATE - REPLACE AFTER LAB RUN`) | Why the Other Two Tools Miss It (Technical Reason) |
| :--- | :--- | :--- |
| **(A) Search-Engine Dorks** | An indexed synthetic `staff_roster.xlsx` file or an `intitle:"index of"` directory page containing internal route hints | Search crawlers index **full document text, file types (`filetype:`), URLs, and HTML titles**. Maltego CE's DNS/email transforms and Recon-ng's domain-host/contact API modules query structured registry and API records, so they miss text buried inside unstructured files or directory listings. |
| **(B) Maltego CE** | A multi-hop visual link tying one synthetic role email (`it.admin@sentrycare.lab`) to a named synthetic person entity, a mail host, and a shared server IP (`192.168.56.10`) in a single canvas | Maltego models **nodes and typed edges natively in a link graph**, letting the analyst spot shared ownership or central hubs visually across multiple hops. Dorks return flat ranked URL lists, and Recon-ng keeps flat SQLite tables without interactive cross-entity graph linking. |
| **(C) Recon-ng** | A clean, deduplicated, timestamped workspace report (`sentrycare_recon.html`) combining hosts, resolved IPs, and contacts across multiple module runs | Recon-ng stores every result in a **normalized SQLite database** driven by repeatable CLI modules and exports directly via `reporting/html`. Search engines provide zero persistent database or deduplication, and Maltego CE focuses on interactive graphs rather than clean batch-generated tabular client reports. |

---

## 5. Social-Engineering Risk Assessment and Countermeasures

### 5.1 How Exposed OSINT Builds a Phishing Pretext

Even harmless-looking public scraps can be combined into a believable **spear-phishing** or **vishing** pretext against hospital staff:

1. **Sender & Authority Mimicry:** Finding synthetic HR/IT emails (`it.admin@sentrycare.lab`, `hr@sentrycare.lab`) plus a staff name from a PDF brochure lets an attacker impersonate an internal colleague or department head.
2. **Believable Technical Hook:** Seeing `Tomcat`, a specific portal URL (`/login`), or an appointment route (`/appointments/view`) helps the attacker write a realistic lure—for example, *"Urgent SentryCare portal session reset required before morning OPD shift."*
3. **Timing & Operational Pressure:** Hospital staff work fast, high-stress shifts where delaying patient lookups feels costly. An attacker uses shift schedules or department terms scraped from brochures to pressure quick clicks or credential entry.
4. **Metadata Leakage:** PDF `Author` and `Creator` fields reveal internal usernames and software versions, which help attackers match internal formatting and target outdated reader apps.

**Risk rating (if exposed on a real hospital):** High. Credential phishing against even one clinical or IT account can bypass perimeter firewalls without exploiting a single server CVE.

### 5.2 Practical Countermeasures

1. **Information-Minimization Policy (Primary Technical/Process Control):**
   - Publish only generic role-based addresses (e.g., `appointments@` or `info@`) instead of named staff emails or direct extensions on public brochures and web pages.
   - Strip document metadata (`Author`, `Creator`, internal paths) before uploading PDFs or spreadsheets (e.g., using `exiftool` or PDF export sanitization) and block directory listings (`Options -Indexes`) and crawler indexing (`robots.txt` + auth gates) on internal/admin paths.
2. **Staff Security Awareness & Out-of-Band Verification:**
   - Run short, practical awareness sessions covering urgent email/call pretexts, how to check sender domains, and a mandatory **call-back rule** (verify unexpected password-reset or payment/data requests over a known internal extension—never using a number inside the suspicious message).
3. **Supporting Email Controls (Brief Note):** Enforce SPF, DKIM, and DMARC (`p=quarantine` / `p=reject`) on real hospital mail domains to block trivial sender spoofing.

---

## 6. Ethical and Legal Boundary Analysis (Live Hospital Pivoting)

A standard **Vulnerability Assessment (VA) Rules of Engagement** authorizes technical checks on named assets (`IPs`, `domains`, `ports`). It does **not** automatically authorize pivoting into **human beings**—such as employees' personal social-media accounts, private emails, family connections, or targeted staff enumeration.

### 6.1 When Separate Written Authorization Is Required

If an assessment on a **live hospital** moves from technical infrastructure to any of the following activities, a **separate, explicitly signed OSINT / Social-Engineering Authorization Addendum** (approved by hospital leadership, HR, and legal counsel) is mandatory:

- Profiling individual doctors, nurses, or IT staff across personal social-media networks (LinkedIn, Instagram, Facebook, personal blogs).
- Building named employee email/phone lists for simulated phishing, smishing, or vishing campaigns.
- Collecting non-work personal identifiers, home addresses, shift rosters, or private photographs.
- Storing or exporting personal data of real employees or patients outside an approved retention window.

### 6.2 Indian Legal and Regulatory Context

- **Information Technology Act, 2000 (as amended by IT Amendment Act, 2008):**
  - **Section 43:** Unauthorized copying, extraction, or access to computer data without owner permission triggers civil liability for compensation.
  - **Section 66:** Performing unauthorized access or data extraction dishonestly or fraudulently becomes a criminal offence (up to **3 years** imprisonment, or fine up to **₹5,00,000**, or **both**).
  - **Section 66C (Identity Theft):** Using any harvested password, signature, or unique identification feature fraudulently carries up to **3 years** imprisonment and fine up to **₹1,00,000**.
  - **Section 66D (Cheating by Personation):** Turning OSINT pretexts into spoofed emails, fake login pages, or impersonation calls against hospital staff crosses straight into Section 66D (up to **3 years** imprisonment and fine up to **₹1,00,000**).
  - **Section 66E (Violation of Privacy):** Capturing, saving, or sharing private images of an individual without consent (for example, from restricted personal accounts) carries up to **3 years** imprisonment, or fine up to **₹2,00,000**, or **both**.
  - **Section 66F (Cyber Terrorism):** Where unauthorized targeting disrupts or endangers critical healthcare infrastructure, penalties can extend up to **imprisonment for life**.
- **CERT-In Directions (28 April 2022, under Section 70B(6), IT Act, 2000):**
  - Real-world phishing campaigns, credential leaks, and unauthorized profiling that lead to compromise are reportable incidents requiring notification to **CERT-In within 6 hours** of detection.
  - Supporting logs must be retained for **180 days** in India with NIC/NPL-synced NTP timestamps—meaning any unapproved OSINT scraping or pretext test leaves verifiable evidence.
- **Data-Protection & Internal Ethics Context:** Real staff names, photos, and contact details are personal data (triggering heightened obligations under Indian data-protection expectations such as the **DPDP Act, 2023**). In this ITA1424 lab, I stay strictly inside `RoE.md`: **synthetic personas only, local seed files only, zero scraping of real people, and zero pretext delivery**.

---

## 7. Task 3 Post-Lab Replacement Steps

1. Save local `./osint_seed/` search outputs (screenshots or text matches) for the six dork patterns in Section 2(A).
2. Build `SentryCare_Lab_Task3.mtgx` in Maltego CE using seeded offline CSV imports, export a redacted PNG, and record exact entity counts.
3. Run the `recon-ng` workspace commands in Section 2(C), seed offline tables as needed, export `./results/sentrycare_recon.html`, and record exact row counts.
4. Replace every `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` reference in Task 3 with actual lab export counts.


---

## Task 4: Host and Port Discovery with Nmap (5 Marks)

| Field | Detail |
| :--- | :--- |
| Student Name | Purushothaman V |
| Registration Number | 192511064 |
| Institution | SIMATS Engineering |
| Course | ITA1424 — Ethical Hacking |
| Target Subnet | SentryCare Multi-Specialty Hospital (Krishnagiri) — Isolated Lab Replica (`192.168.56.0/24`; targets `.10`, `.20`, `.30`, `.40`) |
| Scanner Host | `kali-auditor-192511064` (`192.168.56.100`) |
| Assessment Window | 30 December 2026 – 06 January 2027 (IST) |
| Data Status Notice | **All sample outputs, wall-clock timings, port counts, and packet counts below are `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` until real VM output is pasted in.** |

---

## 1. Scope & Host Discovery Step

Before port scanning, I confirm which isolated replica VMs are online inside `192.168.56.0/24` using a gentle ping sweep (`-sn`, no port scan):

```bash
nmap -sn -T2 192.168.56.0/24 -oN ./results/t4_host_discovery.txt
```

*Baseline expectation (`BASELINE ESTIMATE - REPLACE AFTER LAB RUN`):* 4 target replica hosts up (`192.168.56.10`, `.20`, `.30`, `.40`) plus the local scanner host (`192.168.56.100`) if included in the subnet sweep. All commands below stay strictly inside the isolated host-only subnet per `RoE.md` (no DoS, no brute-force, no exploit scripts).

---

## 2. Commands, Scan Workflows, and Timing Summary Output Slots

### (A) TCP Connect Scan (`-sT`)

- **How it works:** Runs as a normal unprivileged user by calling the OS `connect()` socket API. Completes the full TCP 3-way handshake (`SYN → SYN/ACK → ACK`) on open ports, then immediately closes the socket (`RST/ACK` or `FIN/ACK`).
- **Command:**
  ```bash
  nmap -sT -T3 -Pn --top-ports 1000 192.168.56.10 192.168.56.20 192.168.56.30 192.168.56.40 -oN ./results/t4_scan_sT.txt
  ```
- **Timing Summary Output Slot (`BASELINE ESTIMATE - REPLACE AFTER LAB RUN`):**
  ```text
  # Sample slot — replace with exact final lines from t4_scan_sT.txt
  Host summary: 4 IP addresses (4 hosts up)
  Estimated open TCP ports observed across 4 VMs: 7 to 10 (includes 21, 22, 443, 445, 3306, 8080)
  Nmap done (BASELINE ESTIMATE): scanned in 6.50 seconds
  ```

### (B) SYN Stealth Scan (`-sS`)

- **How it works:** Requires raw socket privileges (`sudo` / root). Sends a TCP `SYN` packet; if `SYN/ACK` arrives, marks the port `open` and sends `RST` immediately without finishing the handshake.
- **Command:**
  ```bash
  sudo nmap -sS -T3 -Pn --top-ports 1000 192.168.56.10 192.168.56.20 192.168.56.30 192.168.56.40 -oN ./results/t4_scan_sS.txt
  ```
- **Timing Summary Output Slot (`BASELINE ESTIMATE - REPLACE AFTER LAB RUN`):**
  ```text
  # Sample slot — replace with exact final lines from t4_scan_sS.txt
  Host summary: 4 IP addresses (4 hosts up)
  Estimated open TCP ports observed across 4 VMs: 7 to 10 (includes 21, 22, 443, 445, 3306, 8080)
  Nmap done (BASELINE ESTIMATE): scanned in 3.20 seconds
  ```

### (C) UDP Scan (`-sU`)

- **How it works:** Requires raw socket privileges (`sudo` / root). Sends UDP datagrams to selected service ports. An ICMP Type 3 Code 3 (`Port Unreachable`) reply confirms `closed`; a UDP response confirms `open`; silence usually reports `open|filtered`.
- **Why scoped ports:** Scanning all 65,535 UDP ports can take hours due to Linux ICMP error rate-limiting (`~1` reply per second per host). For the hospital replica, I scope to common infrastructure UDP services (`53` DNS, `67/68` DHCP, `69` TFTP, `123` NTP, `161` SNMP, `500` IKE, `514` Syslog).
- **Command:**
  ```bash
  sudo nmap -sU -T3 -Pn -p 53,67,68,69,123,161,500,514 --max-retries 3 --host-timeout 10m 192.168.56.10 192.168.56.20 192.168.56.30 192.168.56.40 -oN ./results/t4_scan_sU.txt
  ```
- **Timing Summary Output Slot (`BASELINE ESTIMATE - REPLACE AFTER LAB RUN`):**
  ```text
  # Sample slot — replace with exact final lines from t4_scan_sU.txt
  Host summary: 4 IP addresses (4 hosts up)
  Estimated UDP findings across 4 VMs: 53/udp (lab DNS) and 123/udp (NTP check) open or open|filtered; remaining ports closed or open|filtered
  Nmap done (BASELINE ESTIMATE): scanned in 18.00 seconds
  ```

---

## 3. Comparison of `-sT`, `-sS`, and `-sU`

| Criterion | (A) TCP Connect (`-sT`) | (B) SYN Stealth (`-sS`) | (C) UDP Scan (`-sU`) |
| :--- | :--- | :--- | :--- |
| **Speed** | Moderate to slow (completes full 3-way handshake and OS socket teardown per port) | **Fastest** (half-open raw packets; no full handshake or socket setup overhead) | **Slowest** (silent open ports + ICMP error rate-limiting force waits and retries) |
| **Stealth (IDS / Firewall / App Logs)** | **Lowest.** IDS, firewalls, and **application logs** all see completed connections (e.g., `sshd`/`vsftpd` logs an immediate disconnect) | **Higher on app logs, NOT invisible to IDS/firewall.** Old daemons often skip logging uncompleted handshakes, but firewalls and IDS catch raw SYN probes | **Low to moderate.** Unusual UDP bursts and ICMP Type 3 spikes stand out quickly in firewall/IDS logs |
| **Accuracy on Filtered Ports** | Reliable TCP state distinction (`open` vs `closed` vs `filtered`), though slightly affected by local socket timeouts | **Highest for TCP** (`SYN/ACK` = open, `RST/ACK` = closed, no reply / ICMP admin-prohibited = filtered) | **Lower.** Cannot easily tell an `open` silent UDP port apart from a `filtered` dropped packet (`open|filtered` ambiguity) |
| **Privilege Requirements** | **Unprivileged** normal user works (no root required) | **Root / `sudo` required** (needs raw sockets to craft SYN/RST frames) | **Root / `sudo` required** (needs raw sockets to send probes and read ICMP errors) |

---

## 4. Timing and Accuracy Comparison: `-T2` vs `-T3` vs `-T4` (Same Scan Type: `-sS`)

To compare timing templates fairly, I run the **same scan type (`-sS`), same targets (`192.168.56.10`–`.40`), and same port range (`--top-ports 1000`)** three times, changing only `-T2`, `-T3`, and `-T4`:

```bash
sudo nmap -sS -T2 -Pn --top-ports 1000 192.168.56.10 192.168.56.20 192.168.56.30 192.168.56.40 -oN ./results/t4_sS_T2.txt
sudo nmap -sS -T3 -Pn --top-ports 1000 192.168.56.10 192.168.56.20 192.168.56.30 192.168.56.40 -oN ./results/t4_sS_T3.txt
sudo nmap -sS -T4 -Pn --top-ports 1000 192.168.56.10 192.168.56.20 192.168.56.30 192.168.56.40 -oN ./results/t4_sS_T4.txt
```

| Template | Key Official Nmap Defaults | Estimated Wall-Clock Duration (`BASELINE ESTIMATE - REPLACE AFTER LAB RUN`) | Port-Classification Trade-Offs | Suitability for Hospital / Lab Use |
| :--- | :--- | :---: | :--- | :--- |
| **`-T2` (Polite)** | Initial `--scan-delay` `400 ms`, `--max-parallelism` `1` (serial), `--max-rtt-timeout` `10 s`, `--max-retries` `10` | ~`1600 s` (~`26 min` across 4 hosts × 1000 ports; shorter if scoped to specific ports) | Very accurate, almost no dropped replies or false `filtered` states; lowest bandwidth and CPU spike | **Safest** for fragile legacy devices, strict `RoE.md` low-noise runs, and single-service checks |
| **`-T3` (Normal / Default)** | No base scan delay, dynamic parallelism, `--max-rtt-timeout` `10 s`, `--max-retries` `10` | ~`3.2 s` – `8.0 s` | Good balance of speed and accuracy on a clean host-only LAN; minimal risk of dropping replies | **Recommended default** for routine isolated lab comparisons |
| **`-T4` (Aggressive)** | No base scan delay, dynamic parallelism, `--max-rtt-timeout` `1250 ms`, `--max-retries` `6`, TCP scan delay capped at **`10 ms`** | ~`1.5 s` – `3.0 s` | Fastest, but shorter RTT timeout (`1250 ms`) and `10 ms` TCP delay cap can mislabel slow/rate-limited ports as `filtered` or miss replies on lossy links; generates loud IDS bursts | Good on reliable isolated lab VMs; **too aggressive** for unknown live hospital or IoMT networks |

*Practical note for lab timing:* Because `-T2` sends probes one at a time with a `400 ms` delay, scanning 1,000 ports per host takes roughly 6.5+ minutes per VM (`1000 × 0.4 s ≈ 400 s`), so in practice I either scope `-T2` to the known port list (e.g., `-p 21,22,80,443,445,3306,8080`) or reserve `--top-ports 1000` for `-T3` and `-T4`.

---

## 5. Wireshark Analysis: Why `-sS` Is Called "Stealth" and When Stealth Breaks

To observe the packet difference inside `kali-auditor-192511064`, I capture on the host-only interface (`eth1` or `vboxnet0`) in Wireshark while running `-sS` against `192.168.56.10`:

- **Wireshark Display Filter:** `ip.addr == 192.168.56.10 and tcp.port == 443`

### 5.1 Packet Sequence (Expected Capture — `BASELINE ESTIMATE - REPLACE AFTER LAB RUN`)

| Port State | Packet 1 (Scanner → Target) | Packet 2 (Target → Scanner) | Packet 3 (Scanner → Target) | Handshake Completed? |
| :--- | :--- | :--- | :--- | :--- |
| **Open (`443/tcp`)** | `SYN` (Seq=0) | `SYN, ACK` (Seq=0, Ack=1) | **`RST`** (tears down immediately) | **No** (half-open) |
| **Closed (`9999/tcp`)** | `SYN` (Seq=0) | `RST, ACK` | None needed | No |
| **Filtered** | `SYN` (retransmitted up to `--max-retries`) | No reply (or ICMP Type 3 admin-prohibited) | None | No |

*Compare with `-sT` on open port `443/tcp`:* `SYN → SYN/ACK → ACK` completes the handshake, and then the OS immediately closes it (`RST/ACK` or `FIN/ACK`).

### 5.2 Why It Earned the Name "Stealth"

Historically, older application servers and basic socket loggers only recorded a connection **after** the OS completed the 3-way handshake and returned a socket to `accept()`. Because `-sS` sends `RST` instead of the final `ACK`, the handshake never completes, so the web, SSH, or FTP daemon often never writes an application-layer entry.

*Baseline capture count slot (`BASELINE ESTIMATE - REPLACE AFTER LAB RUN`):* 1 open port probe with `-sS` shows **3 packets** (`SYN`, `SYN/ACK`, `RST`), compared to **4–5 packets** for `-sT` (`SYN`, `SYN/ACK`, `ACK`, `FIN/ACK` or `RST/ACK`).

### 5.3 When Stateful Firewalls and IDS Break `-sS` Stealth

On modern networks (including any real multi-specialty hospital), `-sS` is **not invisible**:

1. **Stateful Firewall Connection Tracking:** Stateful firewalls record every outbound/inbound `SYN` inside their state table. Seeing many half-open entries ending in `RST` from `192.168.56.100` triggers alert rules and logs immediately.
2. **IDS / IPS Signatures (Snort, Suricata, Zeek):** Scanning patterns—dozens or hundreds of sequential `SYN` packets to different ports from one source IP—are trivially detected regardless of whether the final `ACK` is sent.
3. **Packet Capture & Honeypots:** Host-based packet filters, SPAN mirrors, and honeypots record raw incoming `SYN` frames even when the application daemon ignores them.
4. **Rate Limiters & SYN Cookies:** High-rate `-sS` probes can trigger firewall drop policies or temporary IP bans.

Today, `-sS` is used mainly for **speed, lower app-layer log noise, and cleaner TCP flag control**, not to hide from modern defenders.

---

## 6. Impact of 10% Packet Loss on UDP Scans and Justified Hospital-Lab Strategy

### 6.1 Why 10% Packet Loss Inflates False `open|filtered` Results

In a TCP scan, an open port sends `SYN/ACK` and a closed port sends `RST/ACK`, so silence is usually easy to spot. In a **UDP scan (`-sU`)**, silence is normal for open ports, and closed ports rely on **ICMP Type 3 Code 3 (`Port Unreachable`)** replies coming back intact.

Under **10% independent one-way packet loss** (`p = 0.10`):

- Either the outbound UDP probe **or** the returning ICMP `Port Unreachable` reply can be dropped.
- Probability **one single attempt** fails to return the closing ICMP error (assuming no ICMP rate limit):
  $$P(\text{miss on 1 attempt}) = 1 - (0.90 \times 0.90) = 1 - 0.81 = 0.19 = 19.0\%$$
- Probability a **closed** port still looks silently `open|filtered` after `r` retries (`r + 1` total attempts):

| Setting (`--max-retries`) | Total Attempts (`r + 1`) | Round-Trip Miss Rate at 10% Loss (Math) | One-Way Loss Only (`0.10^(r+1)`) | Practical Impact on Closed UDP Ports |
| :---: | :---: | :---: | :---: | :--- |
| `0` (no retry) | 1 | **19.0%** | 10.0% | Nearly 1 in 5 closed ports falsely reported as `open|filtered` |
| `1` | 2 | **3.6%** | 1.0% | Noticeable false `open|filtered` clutter on large scans |
| `2` | 3 | **0.69%** | 0.10% | Low false `open|filtered` rate |
| **`3`** | **4** | **0.13%** | **0.01%** | Very reliable without wasting time on 10 retries per silent open port |

On top of packet loss, **Linux ICMP error rate-limiting** (typically `~1` ICMP Port Unreachable per second per host) drops extra replies during fast probes, pushing false `open|filtered` counts even higher and slowing scans down dramatically.

*Baseline estimate note (`BASELINE ESTIMATE - REPLACE AFTER LAB RUN`):* On a simulated 10%-loss link scanning 100 closed UDP ports with `--max-retries 0`, roughly **15–20** closed ports could inflate to `open|filtered`; raising to `--max-retries 3` cuts that back down near **0–1** while keeping duration manageable on scoped ports.

### 6.2 Justified UDP Strategy for the SentryCare Hospital Lab

To keep results accurate while obeying `RoE.md` (no DoS, polite traffic, bounded runtime), I use this targeted combination instead of scanning all 65,535 UDP ports blindly:

```bash
sudo nmap -sU -Pn -p 53,67,68,69,123,161,500,514 --max-retries 3 --scan-delay 50ms --host-timeout 10m 192.168.56.10 192.168.56.20 192.168.56.30 192.168.56.40 -oN ./results/t4_udp_strategy.txt
```

- **Scoped port list (`53,67,68,69,123,161,500,514`):** Targets realistic hospital/lab services (DNS, DHCP, TFTP, NTP, SNMP, VPN/IKE, Syslog) instead of wasting hours on irrelevant high ports.
- **`--max-retries 3`:** Reduces round-trip false `open|filtered` probability under 10% loss from `19.0%` down to `0.13%` without dragging out genuinely silent open/filtered ports like default `10` retries would.
- **`--scan-delay 50ms`:** Spaces probes gently so Linux ICMP rate limits and legacy lab/medical services are not flooded.
- **`--host-timeout 10m`:** Guarantees one heavily filtered or unresponsive host cannot stall the whole assessment window.
- **Manual follow-up check:** Verify any `open|filtered` UDP hit selectively using one safe single-packet tool (e.g., `dig` on `53/udp` or checking `ss -ulnp` locally on the VM during the authorized audit).

---

## 7. Task 4 Post-Lab Replacement Steps

1. Run the discovery command (`t4_host_discovery.txt`), `-sT`, `-sS`, and `-sU` commands against `192.168.56.10`–`.40` inside `kali-auditor-192511064`.
2. Run the `-T2`, `-T3`, and `-T4` timing comparison on `-sS` (adjusting `-T2` port scope if needed and noting exact port list used) and record actual `Nmap done` wall-clock seconds.
3. Capture the Wireshark `.pcapng` trace for `-sS` (and optionally `-sT`) on `192.168.56.10:443`, verify the `SYN → SYN/ACK → RST` sequence, and export a redacted screenshot.
4. Optionally simulate 10% packet loss on the test interface inside the isolated lab using `tc qdisc` (removing it immediately after the test!) and replace every `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` slot above with real measured counts and timings.


---

## Task 5: Service/Version Enumeration and Banner Grabbing (4 Marks)

| Field | Detail |
| :--- | :--- |
| Student Name | Purushothaman V |
| Registration Number | 192511064 |
| Institution | SIMATS Engineering |
| Course | ITA1424 — Ethical Hacking |
| Target Lab Hosts | SentryCare Multi-Specialty Hospital (Krishnagiri) Isolated Replica (`192.168.56.10`, `.20`, `.30`, `.40`) |
| Assessment Window | 30 December 2026 – 06 January 2027 (IST) |
| Data Status Notice | **All sample banners, versions, output slots, and CVE match counts below are `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` until real VM output is pasted in.** |

---

## 1. Scope & Target Open Ports (From Task 4)

Following `RoE.md`, all checks in Task 5 stay strictly inside `192.168.56.0/24` and target only the expected open TCP ports identified in Task 4:

- `192.168.56.10`: `21/tcp` (FTP), `443/tcp` (HTTPS), `8080/tcp` (Tomcat HTTP)
- `192.168.56.20`: `22/tcp` (SSH), `445/tcp` (SMB)
- `192.168.56.30`: `3306/tcp` (Database)
- `192.168.56.40`: `53/udp` / `123/udp` (DNS / NTP lab management host, checked read-only)

No exploit payloads, backdoor triggers, or brute-force attempts are used. Every check stops at reading service greetings, protocol metadata, and version numbers for defensive patch assessment.

---

## 2. Commands and Output Slots

### (A) Manual Banner Grabbing (`nc` / `telnet`)

Goal: Connect directly to each open TCP port, read the greeting string or response header, and exit immediately.

Commands inside `kali-auditor-192511064`:

```bash
# FTP (21/tcp) — read greeting and quit cleanly
printf 'QUIT\r\n' | nc -nv -w 3 192.168.56.10 21

# HTTPS (443/tcp) — read HTTP headers over TLS
curl -skI --max-time 5 https://192.168.56.10/

# Tomcat HTTP (8080/tcp) — plain HTTP header grab via nc or telnet
printf 'HEAD / HTTP/1.0\r\n\r\n' | nc -nv -w 3 192.168.56.10 8080
telnet 192.168.56.10 8080

# SSH (22/tcp) — read protocol greeting banner only
nc -nv -w 3 192.168.56.20 22

# SMB (445/tcp) — binary protocol, plain text grab returns no readable banner
nc -nv -w 3 192.168.56.20 445

# Database (3306/tcp) — shows raw handshake bytes with partial version string
nc -nv -w 3 192.168.56.30 3306
```

**Manual Banner Output Slot (`BASELINE ESTIMATE - REPLACE AFTER LAB RUN`):**

```text
192.168.56.10:21   → 220 (vsFTPd 2.3.4)
192.168.56.10:443  → Server: Apache/2.4.41 (Ubuntu) (example header)
192.168.56.10:8080 → Server: Apache-Coyote/1.1 or Apache Tomcat/9.0.30
192.168.56.20:22   → SSH-2.0-OpenSSH_7.6p1 Ubuntu-4ubuntu0.3
192.168.56.20:445  → No human-readable ASCII banner (binary SMB protocol)
192.168.56.30:3306 → Binary MySQL/MariaDB greeting packet with embedded version string
```

### (B) Nmap Service/Version Fingerprinting (`-sV` and `-A`)

Goal: Use Nmap's probe library (`nmap-service-probes`) to fingerprint services even when greetings are blank, customized, or binary.

Commands:

```bash
# Polite service/version fingerprinting across all scoped replica hosts
sudo nmap -sV -T2 -Pn --version-intensity 5 -p 21,22,443,445,3306,8080 192.168.56.10 192.168.56.20 192.168.56.30 -oN ./results/t5_nmap_sV.txt

# Comprehensive mode (-A: version, OS detection, default scripts, traceroute) on primary replica only
sudo nmap -A -T2 -Pn -p 21,443,8080 192.168.56.10 -oN ./results/t5_nmap_A_web.txt
```

**Nmap `-sV` / `-A` Output Slot (`BASELINE ESTIMATE - REPLACE AFTER LAB RUN`):**

```text
192.168.56.10:21/tcp   open  ftp      vsftpd 2.3.4
192.168.56.10:443/tcp  open  ssl/http Apache httpd 2.4.41 ((Ubuntu))
192.168.56.10:8080/tcp open  http     Apache Tomcat/Coyote JSP engine 1.1 (Tomcat 9.0.30)
192.168.56.20:22/tcp   open  ssh      OpenSSH 7.6p1 Ubuntu 4ubuntu0.3
192.168.56.20:445/tcp  open  netbios-ssn Samba smbd 4.5.8-Ubuntu
192.168.56.30:3306/tcp open  mysql    MySQL 5.7.29 (or MariaDB replica version)
```

### (C) NSE Scripted Enumeration (Protocol-Aware Read-Only Checks)

Goal: Gather deeper configuration, share, cipher, algorithm, and path details from every open port using safe NSE scripts.

Commands:

```bash
# Port 21/tcp (FTP) — anonymous access check
sudo nmap -T2 -Pn -p 21 --script ftp-anon,ftp-syst 192.168.56.10 -oN ./results/t5_nse_ftp.txt

# Port 443/tcp (HTTPS) — TLS versions, ciphers, and security headers
sudo nmap -T2 -Pn -p 443 --script ssl-enum-ciphers,http-security-headers,http-title 192.168.56.10 -oN ./results/t5_nse_https.txt

# Port 8080/tcp (Tomcat HTTP) — light path and server-header enumeration
sudo nmap -T2 -Pn -p 8080 --script http-enum,http-headers,http-title 192.168.56.10 -oN ./results/t5_nse_tomcat.txt

# Port 22/tcp (SSH) — supported key exchange, host keys, and auth methods
sudo nmap -T2 -Pn -p 22 --script ssh2-enum-algos,ssh-auth-methods 192.168.56.20 -oN ./results/t5_nse_ssh.txt

# Port 445/tcp (SMB) — signing mode, OS/protocol info, and share listing (read-only)
sudo nmap -T2 -Pn -p 445 --script smb2-security-mode,smb-protocols,smb-enum-shares 192.168.56.20 -oN ./results/t5_nse_smb.txt

# Port 3306/tcp (DB) — protocol handshake metadata (no brute-force)
sudo nmap -T2 -Pn -p 3306 --script mysql-info 192.168.56.30 -oN ./results/t5_nse_mysql.txt
```

**NSE Summary Output Slot (`BASELINE ESTIMATE - REPLACE AFTER LAB RUN`):**

```text
21/tcp   (ftp-anon, ftp-syst)         → Anonymous login allowed; UNIX system type reported
443/tcp  (ssl-enum-ciphers, headers)  → TLS 1.0/1.1 accepted; HSTS/CSP/X-Frame-Options missing
8080/tcp (http-enum, http-title)      → Apache Tomcat welcome page and /manager/html path detected
22/tcp   (ssh2-enum-algos, auth)      → password and publickey methods advertised; older KEX check noted
445/tcp  (smb2-security-mode, shares) → Message signing enabled but NOT required; 1–2 lab shares listed
3306/tcp (mysql-info)                 → Protocol 10, exact version, auth plugin, and capability flags read
```

---

## 3. Comparison of Manual Banner Grabbing, Nmap `-sV`/`-A`, and NSE Scripts

| Criterion | (A) Manual Banner Grabbing (`nc` / `telnet`) | (B) Nmap `-sV` / `-A` | (C) NSE Scripted Enumeration |
| :--- | :--- | :--- | :--- |
| **Completeness of Version & Config Detail** | **Low.** Returns only the first greeting line or HTTP header; no ciphers, auth methods, shares, or app routes; weak on binary protocols like SMB | **Medium to high.** Identifies daemon, product, OS hint, and version across text and binary protocols using multi-probe matching | **Highest.** Pulls deep protocol details (TLS 1.0/1.1 list, SMB signing status, anonymous FTP, SSH algorithms, Tomcat paths, DB handshake flags) |
| **False-Banner Resistance** | **Low.** Prints whatever text string the server sends back, even if edited or spoofed | **Moderate.** Matches structural response patterns alongside banners, so simple edits often still reveal the real engine, though text-only services can still trick it | **Highest.** Exercises actual protocol negotiation (ciphers, SMB dialect, HTTP routes, FTP `SYST`), making plain-text spoofing much harder to sustain |
| **Time Taken** | Very fast per single port, but manual typing across 6+ ports takes longer overall | Fast to moderate (`-sV` is quick on 6 ports; `-A` adds OS detection and default scripts, taking slightly longer) | Moderate to slow (running targeted scripts per service adds extra round trips, especially `http-enum` and `ssl-enum-ciphers`) |

---

## 4. Version-Discrepancy Table (Catching Re-Bannered or Spoofed Services)

Comparing all three methods side by side helps catch servers where an admin changed a visible version string (security through obscurity) without actually patching or hardening the underlying daemon.

**Status:** Every row below is a **BASELINE ESTIMATE - REPLACE AFTER LAB RUN**.

| Host & Port | (A) Manual Banner | (B) Nmap `-sV` | (C) NSE Script Finding | Disagreement Flag | Interpretation Note |
| :--- | :--- | :--- | :--- | :---: | :--- |
| `192.168.56.10:21/tcp` | `220 (vsFTPd 2.3.4)` | `vsftpd 2.3.4` | `ftp-syst`: UNIX Type L8; `ftp-anon`: Allowed | **No** (All agree) | Version matches consistently; prioritize urgent upgrade/removal |
| `192.168.56.10:443/tcp` | `Server: Apache` (version hidden) | `Apache httpd 2.4.41 (Ubuntu)` | `ssl-enum-ciphers`: TLS 1.0/1.1 present; headers missing | **Partial** (Banner hides version) | Header trimming (`ServerTokens Prod`) hides version text, but protocol behavior still reveals weak TLS |
| `192.168.56.10:8080/tcp` | `Server: CustomWeb/1.0` (example spoof check) | `Apache Tomcat/Coyote 1.1` | `http-enum`: `/manager/html`, Tomcat error signature (`9.0.30`) | **Yes** (Spoofed header suspected) | Header claims `CustomWeb`, but HTTP responses and default Tomcat routes contradict it |
| `192.168.56.20:22/tcp` | `SSH-2.0-OpenSSH_7.6p1` | `OpenSSH 7.6p1 Ubuntu 4ubuntu0.3` | `ssh2-enum-algos` + `ssh-auth-methods`: `password` enabled | **No** (All agree) | Check distro security backport level before assuming every CVE applies |
| `192.168.56.20:445/tcp` | None (binary protocol) | `Samba smbd 4.5.8-Ubuntu` | `smb2-security-mode`: signing not required; `smb-enum-shares` | **Partial** (Manual grab blank) | Manual text grab cannot read binary SMB; `-sV` and NSE are required |
| `192.168.56.30:3306/tcp` | Partial binary greeting | `MySQL 5.7.29` | `mysql-info`: Protocol `10`, version + auth plugin flags | **No** (Consistent) | Matches DB handshake metadata; verify bind address and patch level |

---

## 5. Mapping Discovered Service Versions to Public CVEs and CVSS Scores

After recording exact version strings from `-sV` and NSE, I cross-check them defensively against the **National Vulnerability Database (NVD)** and local Kali reference index (`searchsploit` used **for version-to-advisory lookup only**, never for running exploits).

Lookup commands (read-only reference):

```bash
searchsploit vsftpd 2.3.4
searchsploit apache tomcat 9.0
searchsploit samba 4.5
searchsploit openssh 7.6
```

**CVE Mapping Table (All lab host mappings are `BASELINE ESTIMATE - REPLACE AFTER LAB RUN`; CVE IDs, affected ranges, and NVD CVSS v3.1 scores reflect published NVD records):**

| Lab Host & Port | Candidate Service Version (`BASELINE ESTIMATE`) | Public CVE ID | Affected Version Range (NVD) | NVD CVSS v3.1 Base Score & Severity | Defensive Summary & Recommended Fix |
| :--- | :--- | :--- | :--- | :---: | :--- |
| `192.168.56.10:21/tcp` | `vsftpd 2.3.4` | **`CVE-2011-2523`** | `vsftpd 2.3.4` (compromised 2011 release archive) | **9.8 — Critical** (`AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H`) | Unauthorized command-handling flaw in the tainted `2.3.4` source package. **Fix:** Remove legacy FTP or replace with SFTP/FTPS using current supported packages. |
| `192.168.56.10:8080/tcp` | `Apache Tomcat 9.0.30` | **`CVE-2020-1938`** (Ghostcat) | Tomcat `9.0.0.M1`–`9.0.30`, `8.5.0`–`8.5.50`, `7.0.0`–`7.0.99` | **9.8 — Critical** (`AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H`) | AJP connector file-read/inclusion risk when AJP is exposed on the network. **Fix:** Upgrade to Tomcat `9.0.31+` and disable or bind AJP to localhost with secret auth. |
| `192.168.56.20:445/tcp` | `Samba 4.5.8` | **`CVE-2017-7494`** (SambaCry) | Samba `3.5.0` to before `4.4.14`, `4.5.10`, `4.6.4` | **9.8 — Critical** (`AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H`) | Allows loading an untrusted shared library from a writable share on vulnerable builds. **Fix:** Upgrade Samba past `4.5.10` / current LTS, restrict SMB access, and require SMB signing. |
| `192.168.56.20:22/tcp` | `OpenSSH 7.6p1` | **`CVE-2018-15473`** | OpenSSH through `7.7` (verify distro backports) | **5.3 — Medium** (`AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:N/A:N`) | Subtle response timing/handling difference allows remote username enumeration. **Fix:** Upgrade OpenSSH (or confirm vendor backport patch) and prefer key-only SSH login. |

*Important accuracy note:* Banner-only CVE lookups produce **false positives** on Ubuntu/Debian/RHEL when distributions **backport security patches** while keeping the upstream base version number (for example, `OpenSSH 7.6p1` or `Apache 2.4.41`). Always verify actual package revision numbers (`dpkg -l` / `apt policy`) during the internal audit (`checklist.md` control `CIS-04`).

---

## 6. Assessment of Deliberate Re-Bannering and Why Protocol-Aware NSE Is Safer

### Why Admins Re-Banner Services

Administrators sometimes edit HTTP `Server` headers, FTP welcome strings, or Tomcat error pages (for example, replacing `Apache Tomcat` with `CustomWeb/1.0`) to slow down automated scanners and hide exact versions. While hiding exact patch strings reduces casual noise, **re-bannering alone does not fix any underlying vulnerability**.

### How Re-Bannering Breaks Simple Checks

- Plain greeting checks (`nc`, `telnet`, `curl -I`) trust a single text line verbatim, so they report `CustomWeb/1.0` and miss matching CVEs completely.
- Even `-sV` can downgrade confidence or report an uncertain match if only a minimal greeting is returned before a custom probe matches.

### Why Protocol-Aware NSE Checks Are a Harder-to-Fool Fallback

Protocol-aware NSE scripts do not rely on one editable banner string. Instead, they talk the service's actual protocol state machine and inspect behavioral artifacts that are much harder to fake without breaking real clients:

1. **TLS/SSL behavior (`ssl-enum-ciphers`):** Tests real handshake negotiation—an admin cannot hide TLS 1.0/1.1 acceptance by renaming a web banner.
2. **SMB dialect and security flags (`smb2-security-mode`, `smb-protocols`):** Reads binary negotiate-protocol fields directly (such as signing-required bits).
3. **HTTP behavior & structure (`http-enum`, `http-headers`):** Detects characteristic default routes (`/manager/html`), cookie names (`JSESSIONID`), error-page HTML layout, and response ordering—clues left behind even when `Server:` is spoofed.
4. **SSH & MySQL handshakes (`ssh2-enum-algos`, `mysql-info`):** Reads real offered ciphers, key types, protocol version bytes, and auth plugins that the server must advertise truthfully for valid clients to connect.

**Practical takeaway:** Use manual banners only as a quick sanity check. Combine **`-sV` + protocol-aware NSE checks + internal package verification (`CIS-04`)** to defeat re-bannering and eliminate backported-version false positives at the same time.

---

## 7. Task 5 Post-Lab Replacement Steps

1. Run the manual `nc`/`curl`/`telnet` checks from Section 2(A) against `192.168.56.10`, `.20`, and `.30` and paste exact sanitized greetings into the output slot.
2. Run `nmap -sV` and `-A` (`t5_nmap_sV.txt`, `t5_nmap_A_web.txt`) plus all six targeted NSE scripts (`t5_nse_*.txt`).
3. Populate the Version-Discrepancy Table (Section 4) with actual captured strings and flag any real banner mismatch.
4. Confirm exact installed package revisions inside the replica VMs, update the CVE/CVSS table (Section 5) for the real versions present, and remove all `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` labels.


---

## Task 6: Automated Vulnerability Scanners (5 Marks)

| Field | Detail |
| :--- | :--- |
| Student Name | Purushothaman V |
| Registration Number | 192511064 |
| Institution | SIMATS Engineering |
| Course | ITA1424 — Ethical Hacking |
| Target Environment | SentryCare Multi-Specialty Hospital (Krishnagiri) — Isolated Lab Replica (`192.168.56.10`, `.20`, `.30`, `.40`) |
| Test Machine Baseline | 4-core CPU lab VM / host (`kali-auditor-192511064`, `192.168.56.100`) |
| Custom Template File | `sentrycare-marker-check.yaml` |
| Data Status Notice | **All finding counts, true/false-positive totals, overlap figures, durations, and CPU/RAM figures below are `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` until real scanner exports are pasted in.** |

---

## 1. Run Notes and Report Export Slots

Per `RoE.md`, all three scanners are configured with **safe checks enabled**, **no Denial-of-Service plugins**, **no brute-force credential attacks**, and target scope locked strictly to `192.168.56.10`, `.20`, `.30`, and `.40`.

### (A) Nessus Essentials

- **License & Scope:** Free Essentials tier supports up to 16 IP addresses, which comfortably fits our 4 replica VMs.
- **Policy Setup:** Choose **Basic Network Scan**, enter targets `192.168.56.10, 192.168.56.20, 192.168.56.30, 192.168.56.40`, keep **Safe Checks** enabled, disable DoS / aggressive web tests, leave discovery set to standard TCP/ICMP inside the host-only LAN.
- **Export Steps:** Export completed scan as `.nessus` (raw archive), `.csv` (for triage and overlap counting), and `.html` / `.pdf` (redacted summary).
- **Report Export Slot (`BASELINE ESTIMATE - REPLACE AFTER LAB RUN`):**
  ```text
  File: ./results/t6_nessus_sentrycare.csv (plus .nessus / .pdf)
  Scan policy: Basic Network Scan (Safe Checks ON)
  Estimated total findings (Critical–Low): 14
  Estimated duration: 18 min
  ```

### (B) OpenVAS / Greenbone Vulnerability Management (GVM)

- **Startup & Feed Check:** Start local GVM services (`sudo gvm-start`), verify NVT/SCAP/CERT feeds are synced before isolating the VM offline, and open the Greenbone web UI locally (`https://127.0.0.1:9392`).
- **Task Setup:** Create a Target containing `192.168.56.10`–`.40`, choose **Full and fast** scan config (default non-destructive checks), set Alive Test to **Consider Alive** if ICMP is filtered between host-only VMs.
- **Export Steps:** Download report as `.xml`, `.csv`, and `.pdf` inside `./results/`.
- **Report Export Slot (`BASELINE ESTIMATE - REPLACE AFTER LAB RUN`):**
  ```text
  File: ./results/t6_openvas_sentrycare.csv (plus .xml / .pdf)
  Scan config: Full and fast (unauthenticated baseline)
  Estimated total findings (Critical–Low): 17
  Estimated duration: 28 min
  ```

### (C) Nuclei

- **How it works:** Fast CLI template runner (YAML checks) focused mainly on HTTP/HTTPS misconfigurations, exposed paths, default pages, and selected network templates.
- **Commands (strictly rate-limited inside isolated lab):**
  ```bash
  printf 'https://192.168.56.10\nhttp://192.168.56.10:8080\n' > ./results/t6_nuclei_targets.txt
  nuclei -l ./results/t6_nuclei_targets.txt -severity low,medium,high,critical -rl 20 -c 5 -o ./results/t6_nuclei.txt -jsonl-export ./results/t6_nuclei.jsonl
  ```
- **Note:** Because redirection (`>`) creates the target file locally inside the lab VM, no external host is contacted. For complete clean logs without extra noise, I also run the custom lab template (`sentrycare-marker-check.yaml`) shown in Section 4.
- **Report Export Slot (`BASELINE ESTIMATE - REPLACE AFTER LAB RUN`):**
  ```text
  Files: ./results/t6_nuclei.txt and ./results/t6_nuclei.jsonl
  Rate limit: 20 req/s, concurrency 5 (custom lab template included)
  Estimated total findings (Critical–Low): 10
  Estimated duration: 3.5 min
  ```

---

## 2. Scanner Comparison Table (4-Core Machine)

**Status:** Every numeric value in this table is a **BASELINE ESTIMATE - REPLACE AFTER LAB RUN**.

*False-Positive Rate % formula (same as Task 1):* `(Non-real findings / Total findings) × 100`.

| Criterion | (A) Nessus Essentials | (B) OpenVAS / Greenbone (GVM) | (C) Nuclei |
| :--- | :---: | :---: | :---: |
| **Total Findings (Crit–Low)** | 14 | 17 | 10 |
| **Manually Verified True Positives (TP)** | 11 | 12 | 8 |
| **Non-Real / False Positives (FP)** | 3 | 5 | 2 |
| **False-Positive Rate %** | **21.4%** | **29.4%** | **20.0%** |
| **Scan Duration (4 VMs)** | ~18 min | ~28 min | ~3.5 min |
| **CPU Usage (4-Core Machine)** | ~45%–70% | ~60%–90% | ~15%–30% |
| **RAM Usage (4-Core Machine)** | ~2.0–2.8 GB | ~3.2–4.5 GB | ~0.3–0.6 GB |

*Quick calculation check (baseline estimates):*
- Nessus: `14 - 11 = 3 FP` → `(3 / 14) × 100 = 21.4%`.
- OpenVAS: `17 - 12 = 5 FP` → `(5 / 17) × 100 = 29.4%`.
- Nuclei: `10 - 8 = 2 FP` → `(2 / 10) × 100 = 20.0%`.

---

## 3. Severity-by-Tool Table and Overlap Counts

### 3.1 Severity Breakdown (BASELINE ESTIMATE - REPLACE AFTER LAB RUN)

| Scanner | Critical | High | Medium | Low | Total (Crit–Low) |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **(A) Nessus Essentials** | 2 | 3 | 5 | 4 | **14** |
| **(B) OpenVAS / Greenbone (GVM)** | 2 | 4 | 6 | 5 | **17** |
| **(C) Nuclei** | 1 | 2 | 4 | 3 | **10** |

### 3.2 Overlap Across Verified True Positives (BASELINE ESTIMATE - REPLACE AFTER LAB RUN)

Counting **unique manually verified true positives** (`15` total unique TPs across the union of all three tools):

| Overlap Bucket | Verified TP Count | Representative Lab Examples |
| :--- | :---: | :--- |
| **Found by all three (A ∩ B ∩ C)** | **6** | Outdated `vsftpd 2.3.4` banner, anonymous FTP, missing HSTS/CSP/X-Frame-Options, legacy TLS 1.0/1.1, exposed Tomcat manager path |
| **Found by exactly two — (A) and (B) only** | **3** | Weak SMB signing (`445/tcp`), outdated Samba version, SSH weak config/banner finding |
| **Found by exactly two — (A) and (C) only** | **1** | Tomcat default welcome/exposed route finding |
| **Found by exactly two — (B) and (C) only** | **0** | None in baseline estimate |
| **Found by only one — (A) Nessus only** | **1** | Plugin-specific TLS/OS hardening advisory |
| **Found by only one — (B) OpenVAS only** | **3** | Legacy DB version/config check and extra NVT low-severity items |
| **Found by only one — (C) Nuclei only** | **1** | Custom SentryCare marker + missing HSTS template (`sentrycare-marker-check.yaml`) |
| **Total Unique Verified TPs (A ∪ B ∪ C)** | **15** | Check per tool: A = `6+3+1+1 = 11`, B = `6+3+0+3 = 12`, C = `6+1+0+1 = 8` |

---

## 4. Custom Nuclei YAML Template (Lab Web-App Marker)

To catch an application-specific lab marker that generic scanners do not have a rule for, I created a minimal, read-only custom template saved at `sentrycare-marker-check.yaml`. It checks that the replica responds with HTTP `200`, displays the `SentryCare` page marker, and lacks the `Strict-Transport-Security` header:

```yaml
id: sentrycare-lab-marker-check

info:
  name: SentryCare Lab Replica Marker and Missing HSTS Check
  author: Purushothaman V (192511064)
  severity: low
  description: Defensive lab check verifying the SentryCare replica landing page marker and confirming whether Strict-Transport-Security is missing.
  tags: lab,headers,sentrycare,ita1424

http:
  - method: GET
    path:
      - "{{BaseURL}}/"

    matchers-condition: and
    matchers:
      - type: status
        status:
          - 200

      - type: word
        part: body
        words:
          - "SentryCare"

      - type: word
        part: header
        words:
          - "Strict-Transport-Security"
        negative: true
```

### Verification Commands

```bash
# 1. Validate YAML syntax before running
nuclei -t ./sentrycare-marker-check.yaml -validate

# 2. Run against the isolated replica web host with debug output
nuclei -t ./sentrycare-marker-check.yaml -u https://192.168.56.10 -debug
```

Why this is useful: changing only a single YAML file lets me add organization-specific checks (staging banners, custom headers, missing security headers on in-house pages) in under a minute without waiting for a commercial plugin update.

---

## 5. Impact of Running All Three Scanners Simultaneously on a Constrained `256kbit` Link

Suppose we throttle the lab VM's outbound interface to simulate a slow hospital branch or WAN link:

```bash
# Run only inside the isolated test VM during the controlled experiment
sudo tc qdisc add dev eth0 root netem rate 256kbit

# Immediately remove after testing
sudo tc qdisc del dev eth0 root
```

*(Note: verify the active host-only interface name first using `ip a`, since VirtualBox/VMware often uses `eth1` or `enp0s8` instead of `eth0`.)*

### 5.1 Throughput Math & Effects on Completion Time and Completeness

- Total link capacity at `256 kbit/s` = **`32 KB/s`** (`~1.92 MB/min`).
- Running Nessus, OpenVAS, and Nuclei **in parallel** splits that tiny pipe three ways—roughly **`10.7 KB/s` (`~85 kbit/s`) per scanner**.
- **Completion time impact (`BASELINE ESTIMATE - REPLACE AFTER LAB RUN`):**
  - OpenVAS and Nessus normally send thousands of probes, TLS handshakes, and HTTP page fetches; on a shared `256 kbit/s` link, a scan that finished in `18–28 min` on a local LAN can easily stretch past **2 to 4+ hours** or hit global timeouts.
  - Nuclei requests queue up behind large OpenVAS/Nessus responses, stalling template checks and triggering client timeout errors.
- **Result completeness impact:**
  - Dropped or delayed packets cause **silent false negatives**—plugins time out halfway through checks, TLS handshake probes abort, and HTTP body matchers receive incomplete responses.
  - On a 4-core machine, Nessus (~`2.0–2.8 GB` RAM) + OpenVAS (~`3.2–4.5 GB` RAM) + Nuclei (~`0.3–0.6 GB` RAM) running together consume **`~5.5–7.9 GB` RAM** and push CPU near `100%`, causing extra jitter, swapping, and crashed scan workers.
- **Hospital stability risk:** Concurrent multi-scanner bursts are the fastest way to trip IDS alerts or knock over fragile legacy services/medical devices on a real clinic WAN.

### 5.2 Justified Scanner Choice: Sequential vs. Parallel

**Recommended approach for the SentryCare hospital lab (and real constrained networks): Run scanners SEQUENTIALLY, not in parallel.**

Suggested order:

1. **First — Nuclei** (`-rl 20 -c 5`, plus `sentrycare-marker-check.yaml`): finishes in ~3.5 minutes using minimal CPU/RAM, catching fast web misconfigurations and custom markers first.
2. **Second — Nessus Essentials** (safe checks ON): lighter RAM/CPU footprint and cleaner false-positive rate (`21.4%` baseline) than OpenVAS for comprehensive network/CVE checks.
3. **Third — OpenVAS / Greenbone** (only if a second independent engine is needed for cross-validation): runs after Nessus finishes so RAM/CPU and bandwidth stay uncontested.

**Why not parallel?** Parallel scanning only helps on high-bandwidth, well-provisioned isolated staging networks (`16+ GB` RAM, `1 Gbps` LAN) with tight maintenance windows. On a 4-core lab VM or a `256 kbit/s` hospital branch link, parallel execution delivers **worse accuracy, incomplete plugin coverage, and much higher outage risk** for little or no real time savings.

---

## 6. Task 6 Post-Lab Replacement Steps

1. Run Nessus Essentials, OpenVAS/GVM, and Nuclei **one at a time** against `192.168.56.10`–`.40` and record exact wall-clock durations and peak CPU/RAM (`htop` or `vmstat`).
2. Manually verify every candidate finding to calculate real TP, FP, and False-Positive Rate % values, plus exact severity and Venn overlap counts.
3. Validate and run `sentrycare-marker-check.yaml` against `https://192.168.56.10` and save a redacted `-debug` screenshot.
4. Optionally test `tc qdisc add dev eth0 root netem rate 256kbit` (confirm interface name first and remove immediately after!) for a short timed sample, then replace every `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` marker with measured numbers.


---

## Task 7: Web-Application Vulnerability Scanning (4 Marks)

| Field | Detail |
| :--- | :--- |
| Student Name | Purushothaman V |
| Registration Number | 192511064 |
| Institution | SIMATS Engineering |
| Course | ITA1424 — Ethical Hacking |
| Target Lab Web App | SentryCare Replica Web App (`https://192.168.56.10`) and Isolated Practice Target (DVWA / OWASP Juice Shop on `http://192.168.56.10:3000`) |
| Assessment Window | 30 December 2026 – 06 January 2027 (IST) |
| Standard Referenced | OWASP Top 10:2025 (`A01`–`A10`) |
| Data Status Notice | **All sample counts, false-positive rates, alert categories, and findings below are `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` until real web-scan output is pasted in.** |

---

## 1. Commands, Setup Notes, and Output Slots

All checks run strictly against the isolated host-only replica (`192.168.56.10`) using synthetic test accounts only, matching `RoE.md` (no DoS, no brute-force flooding, no real patient data).

### (A) Nikto (Web Server & Misconfiguration Scanner)

- **Purpose:** Quickly checks server software banners, missing HTTP headers, default files, risky HTTP methods, and common misconfigurations.
- **Commands inside `kali-auditor-192511064`:**
  ```bash
  # Isolated DVWA / Juice Shop replica target (tuning excludes DoS checks)
  nikto -h http://192.168.56.10:3000 -Tuning 1,2,3,b -maxtime 10m -o ./results/t7_nikto_app.txt -Format txt

  # SentryCare HTTPS portal replica check
  nikto -h https://192.168.56.10 -ssl -Tuning 1,2,3,b -maxtime 10m -o ./results/t7_nikto_ssl.txt -Format txt
  ```
- **Tuning note:** `-Tuning 1,2,3,b` focuses on interesting files, misconfigurations, information disclosure, and software identification while skipping denial-of-service style probes.
- **Output Slot (`BASELINE ESTIMATE - REPLACE AFTER LAB RUN`):**
  ```text
  File: ./results/t7_nikto_app.txt and ./results/t7_nikto_ssl.txt
  Estimated findings: 12 items (mostly missing headers, server banners, default paths)
  Estimated verified true positives: 9 (3 false positives / informational noise)
  Estimated runtime: 4 to 7 min
  ```

### (B) OWASP ZAP (Spider + Active Scan)

- **Purpose:** Crawls dynamic routes (including JavaScript SPAs like Juice Shop), runs passive checks while browsing, and sends active probes for common web flaws (XSS, SQLi patterns, header issues, misconfigurations).
- **GUI Workflow Notes:**
  1. Launch OWASP ZAP (`zaproxy`) inside `kali-auditor-192511064` and create a **Context** restricted strictly to `192.168.56.10`.
  2. Exclude state-breaking paths such as `/logout`, `/delete`, or `/reset` so the scan does not drop the test session or wipe the replica.
  3. Run **Traditional Spider** (and **Ajax Spider** for SPA pages like Juice Shop) to build the site tree.
  4. Review **Passive Scan** alerts generated automatically during crawling.
  5. Run a low-rate **Active Scan** (set Strength to `Medium`, Threads per Host to `2` to stay polite under `RoE.md`).
  6. Export the HTML and JSON/CSV report to `./results/t7_zap_report.html`.
- **Optional CLI Baseline Command (non-destructive quick pass):**
  ```bash
  zap-baseline.py -t http://192.168.56.10:3000 -r t7_zap_baseline.html
  ```
- **Output Slot (`BASELINE ESTIMATE - REPLACE AFTER LAB RUN`):**
  ```text
  File: ./results/t7_zap_report.html (plus t7_zap_baseline.html)
  Estimated alerts (High–Low): 18 alerts (High: 2, Medium: 7, Low: 9)
  Estimated verified true positives: 13 (5 false positives / duplicate path flags)
  Estimated runtime: 15 to 25 min (spider + medium active scan)
  ```

### (C) Manual Proxy & Browser DevTools Review

- **Purpose:** Inspects real requests, responses, cookies, browser storage, and application rules that automated scanners cannot reason about.
- **Setup & Safe Checks:**
  1. Route browser traffic through a local proxy (ZAP Proxy or Burp Suite Community on `127.0.0.1:8080`) targeting only `192.168.56.10`.
  2. Open **Browser DevTools** (`F12`):
     - **Network tab:** Inspect status codes, API JSON responses, CSRF tokens, and overly verbose error messages.
     - **Application tab:** Check `Cookies` (`HttpOnly`, `Secure`, `SameSite` flags) and verify sensitive tokens or synthetic patient data are not sitting in `localStorage`.
     - **Console / Sources:** Spot hardcoded staging URLs, debug comments, or client-side-only validation rules.
  3. Test authorization and input rules safely using two synthetic accounts (`patient_a` and `patient_b`):
     - Swap a synthetic appointment/order ID in one request to confirm server-side ownership checks (`GT-10`).
     - Test edge values once (e.g., past booking date or negative ID) to see if the server rejects invalid input.
- **Output Slot (`BASELINE ESTIMATE - REPLACE AFTER LAB RUN`):**
  ```text
  Notes file: ./results/t7_manual_proxy_notes.md
  Estimated findings: 8 verified issues (includes IDOR, past-date booking, weak cookie/localStorage, missing CSRF)
  Estimated false positives: 0 (every issue manually confirmed on screen)
  Estimated time spent: 45 to 60 min
  ```

---

## 2. Comparison of Nikto, OWASP ZAP, and Manual Review

**Status:** False-positive rates and finding counts below are **BASELINE ESTIMATE - REPLACE AFTER LAB RUN**.

| Criterion | (A) Nikto | (B) OWASP ZAP (Spider + Active) | (C) Manual Proxy / DevTools |
| :--- | :--- | :--- | :--- |
| **OWASP Top-10 Relevance** | Narrow; mostly hits **Security Misconfiguration (`A02`)** and outdated component banners (`A03`) | Broad across **technical web flaws** (`A02`, `A04`, `A05`, some `A07`/`A10`) | Highest overall; the **only** method that reliably tests `A01` access control, `A06` insecure design, and `A09` logging/alerting context |
| **False-Positive Rate (`BASELINE ESTIMATE`)** | Moderate to high — **`~25.0%`** (`3 / 12`) due to generic path/banner checks | Moderate — **`~27.8%`** (`5 / 18`) from duplicate alerts, noisy heuristics, or missing context | Very low — **`~0.0%`** (`0 / 8`) because every finding is reproduced and checked by hand |
| **Business-Logic vs. Technical Misconfiguration** | **Technical misconfiguration only.** Zero understanding of multi-step workflows or user roles | **Mostly technical flaws.** Good at parameter fuzzing and headers; weak at workflows and authorization logic | **Excels at business logic and authorization** while also verifying real impact of technical findings |
| **Typical Speed** | Fast (`~4–7 min`) | Moderate (`~15–25 min` including Ajax spider) | Slowest (`~45–60 min` focused review) |

---

## 3. OWASP Top 10:2025 Coverage Matrix (`A01`–`A10`)

**Status:** Ratings below are **BASELINE ESTIMATE - REPLACE AFTER LAB RUN** (reflecting typical unauthenticated/semi-authenticated student-lab runs).

| OWASP Top 10:2025 Category | (A) Nikto | (B) OWASP ZAP | (C) Manual Proxy / DevTools | Short Lab Note |
| :--- | :---: | :---: | :---: | :--- |
| **`A01:2025` — Broken Access Control** (includes SSRF) | None | Weak / Partial | **Strong** | Scanners miss horizontal IDOR (`GT-10`) and role checks without manual dual-account testing |
| **`A02:2025` — Security Misconfiguration** | **Strong** | **Strong** | Partial | Nikto and ZAP quickly catch missing headers, directory listings, default files, and verbose banners |
| **`A03:2025` — Software Supply Chain Failures** | Partial | Partial | Partial | Banners hint at outdated packages; full check needs internal package/dependency audit (`CIS-04` / SBOM) |
| **`A04:2025` — Cryptographic Failures** | Partial | **Strong** | Partial | ZAP flags weak cookies/HTTP transport; pair with `ssl-enum-ciphers` for exact TLS 1.0/1.1 checks |
| **`A05:2025` — Injection** | Weak | **Strong** | **Strong** | ZAP active scan finds common XSS/SQLi probes; manual testing catches tricky or stored injection |
| **`A06:2025` — Insecure Design** | None | None | **Strong** | Requires human judgment (booking rules, missing workflow gates, rate-limit design) |
| **`A07:2025` — Authentication Failures** | None | Partial | **Strong** | Automated scanners rarely test MFA bypass, session rotation, or account-lockout workflows safely |
| **`A08:2025` — Software or Data Integrity Failures** | None | Weak | Partial | Needs manual review of unsigned cookies/tokens, upload checks, and client/server integrity controls |
| **`A09:2025` — Security Logging & Alerting Failures** | None | None | Partial (via internal check) | Cannot be verified cleanly from HTTP alone; audited internally in `checklist.md` control `CIS-07` |
| **`A10:2025` — Mishandling of Exceptional Conditions** | Weak | Partial | **Strong** | ZAP may trigger occasional stack traces, but manual edge-case testing spots fail-open logic and bad error states |

*Syllabus cross-reference note:* If compared against the older **OWASP Top 10:2021** numbering, `A02:2025` corresponds to `A05:2021` (Security Misconfiguration), `A03:2025` expands `A06:2021` (Vulnerable and Outdated Components), `A05:2025` corresponds to `A03:2021` (Injection), `A06:2025` matches `A04:2021` (Insecure Design), and `A10:2021` (SSRF) is folded into `A01:2025`.

---

## 4. Workflow and Business-Logic Flaws Missed by Automated Tools

Automated web scanners like Nikto and ZAP look for known bad patterns (missing headers, reflected payloads, error strings). They **do not understand hospital rules**, so an HTTP `200 OK` response looks completely fine to them—even when the action breaks clinic logic.

Examples on the SentryCare replica (or DVWA/Juice Shop practice equivalents):

1. **Past-Date Appointment Booking:** Client-side HTML date picker blocks yesterday's date in the browser, but editing the POST request to `appointment_date=2020-01-01` succeeds on the server. Automated scanners do not know an appointment cannot happen in the past.
2. **Negative Patient IDs or Negative Quantities / Fees:** Sending `patient_id=-1`, `quantity=-5`, or `billing_amount=-500` can trigger unexpected database lookups, error leakage, or inverted credit totals. Scanners rarely construct domain-meaningful negative business values.
3. **Horizontal IDOR (`GT-10`):** Changing `/appointments/view?id=101` to `/appointments/view?id=102` while signed in as `patient_a` returns `patient_b`'s synthetic booking. ZAP sees a valid `200 OK` HTML page with zero syntax errors.
4. **Skipped Multi-Step Workflow:** Jumping straight to `/appointments/confirm` or `/lab-report/release` without passing the required triage or verification step first.
5. **Double-Booking Race Condition:** Submitting two identical slot requests in the same millisecond books one doctor/time slot twice.

**How to fix:** Enforce **server-side validation** for every date range, ID format, positive numeric bound, and workflow state transition; verify record ownership against the authenticated session user on every API/page request; and add negative unit tests covering past dates and negative inputs.

---

## 5. Recommended Sprint Workflow for a One-Person Security Team

Working alone inside a tight academic or real-world sprint (approx. **2.5 to 3 hours** per target app replica), the smartest approach is to let quick automated tools handle repetitive noise first so most human time goes into high-value logic and access-control checks:

| Step | Time Box | Activity | Tool / Output | Trade-Off |
| :--- | :---: | :--- | :--- | :--- |
| **1. Map & Scope** | 15 min | Confirm `RoE.md` boundaries, create 2 synthetic accounts (`patient_a`, `patient_b`), list main workflows | Notes + ZAP Context | Small upfront delay prevents accidental out-of-scope or session-breaking scans |
| **2. Fast Server Sweep** | 10 min | Run polite `nikto -Tuning 1,2,3,b` (plus `sentrycare-marker-check.yaml` from Task 6) | `t7_nikto_app.txt` | Catches easy headers/banners fast; leaves deep app logic untouched |
| **3. Guided Crawl + Passive** | 25 min | Walk through every main page once through ZAP/Burp proxy, then run Traditional/Ajax Spider | Site tree + passive alerts | Manual browsing feeds authenticated routes into the spider that blind crawling misses |
| **4. Manual Logic & Auth Review** | 60 min | Test `A01` IDOR, `A06` past-date/negative inputs, `A07` auth/session cookies, workflow step-skipping | `t7_manual_proxy_notes.md` | Best ROI per minute for critical real-world bugs; limited by how many routes one person covers |
| **5. Controlled Active Scan** | 25 min | Run scoped, medium-strength ZAP Active Scan (`2` threads, destructive URLs excluded) | `t7_zap_report.html` | Good safety net for missed XSS/SQLi; requires manual triage to drop ~28% FP noise |
| **6. Triage & Report** | 30 min | Remove false positives, pair findings with remediation advice, update `checklist.md` and `report.md` | Final clean deliverable | Defers full exhaustive fuzzing of low-risk static pages to stay on schedule |

*Why this order works:* Running **manual logic review before or right alongside the controlled active scan** ensures a noisy scan never corrupts synthetic test data or gets pushed to the end when you run out of time.

---

## 6. Task 7 Post-Lab Replacement Steps

1. Run Nikto against `http://192.168.56.10:3000` and `https://192.168.56.10` and paste exact sanitized finding counts.
2. Export the OWASP ZAP HTML/JSON report (with `/logout` and `/delete` excluded) and record exact High/Medium/Low alert counts.
3. Complete the manual proxy/DevTools review with two synthetic accounts (`patient_a`, `patient_b`) and confirm whether past-date booking, negative IDs, or IDOR trigger on the lab app.
4. Replace every `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` label in Task 7 with verified numbers and screenshots.


---

## Task 8: Network Topology and Attack-Surface Mapping (5 Marks)

| Field | Detail |
| :--- | :--- |
| Student Name | Purushothaman V |
| Registration Number | 192511064 |
| Institution | SIMATS Engineering |
| Course | ITA1424 — Ethical Hacking |
| Ground-Truth Lab Segment | Flat Host-Only Virtual Network (`192.168.56.0/24`, no NAT / no bridged adapter) |
| Replica Adapter Truth | 4 target VMs (`.10`, `.20`, `.30`, `.40`) + 1 scanner VM (`.100`) on 1 shared Layer 2 broadcast domain |
| Assessment Window | 30 December 2026 – 06 January 2027 (IST) |
| Data Status Notice | **All sample hosts, hop counts, packet counts, and error totals below are `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` until real topology output is pasted in.** |

---

## 1. Commands and Topology-Diagram Notes

Per `RoE.md`, all commands stay strictly inside the isolated host-only subnet `192.168.56.0/24` with gentle probe rates and no external routing.

### (A) `traceroute` / `mtr` Path Mapping

- **Purpose:** Discovers intermediate Layer 3 hops (routers) between `kali-auditor-192511064` (`192.168.56.100`) and each target replica host using incrementing TTL values.
- **Commands inside `kali-auditor-192511064`:**
  ```bash
  # Standard UDP/ICMP hop trace against primary web replica
  traceroute -n 192.168.56.10

  # TCP-based traceroute fallback to port 443 (useful if ICMP/UDP is dropped)
  sudo traceroute -T -p 443 -n 192.168.56.10

  # Quick bounded mtr report (5 cycles only — polite, no continuous flooding)
  mtr --report --report-cycles 5 -n 192.168.56.10
  mtr --report --report-cycles 5 -n 192.168.56.20
  ```
- **Sample Output Slot (`BASELINE ESTIMATE - REPLACE AFTER LAB RUN`):**
  ```text
  192.168.56.10 → 1 hop (direct host-only virtual switch; 0% packet loss)
  192.168.56.20 → 1 hop (direct host-only virtual switch; 0% packet loss)
  192.168.56.30 → 1 hop (or timeouts if host firewall drops ICMP/UDP TTL replies)
  ```

### (B) Nmap `--traceroute -O` Combined with Host Discovery

- **Purpose:** Combines Layer 2/Layer 3 host discovery (`-sn`), OS fingerprinting (`-O`), and traceroute hop mapping (`--traceroute`) into one repeatable scan output.
- **Commands:**
  ```bash
  # Step 1: Gentle subnet host discovery (ARP on local L2 host-only LAN)
  sudo nmap -sn -T2 192.168.56.0/24 -oN ./results/t8_discovery.txt

  # Step 2: OS detection + hop trace against scoped replica ports
  sudo nmap -O --traceroute -T2 -Pn -p 21,22,53,443,445,3306,8080 192.168.56.10 192.168.56.20 192.168.56.30 192.168.56.40 -oN ./results/t8_nmap_topo.txt
  ```
- **Sample Output Slot (`BASELINE ESTIMATE - REPLACE AFTER LAB RUN`):**
  ```text
  Hosts discovered: 4 target VMs (.10, .20, .30, .40)
  TRACEROUTE: HOP 1 → direct address for each VM (no intermediate router)
  OS estimates: Linux kernel 4.x/5.x across replica VMs (exact string verified after run)
  ```

### (C) Passive Broadcast Capture (`tcpdump` / Wireshark for ARP / mDNS / NetBIOS)

- **Purpose:** Listens silently for routine LAN broadcasts (`ARP`, `mDNS` UDP `5353`, `NetBIOS` UDP `137`/`138`) without transmitting a single probe packet.
- **Commands inside `kali-auditor-192511064` (replace `eth1` with actual host-only NIC from `ip a`):**
  ```bash
  # Capture up to 200 broadcast/discovery packets passively into pcap
  sudo tcpdump -i eth1 -n -c 200 'arp or port 5353 or port 137 or port 138' -w ./results/t8_passive_bcast.pcap

  # Read captured summary without writing extra traffic
  tcpdump -nn -r ./results/t8_passive_bcast.pcap
  ```
- **Wireshark Display Filter:** `arp or mdns or nbns or browser`
- **Sample Output Slot (`BASELINE ESTIMATE - REPLACE AFTER LAB RUN`):**
  ```text
  ARP speakers seen: 3 to 4 VMs (.10, .20, .40; quiet DB VM .30 may be missed during short window)
  mDNS / NetBIOS names seen: 1 to 2 hostnames (e.g., sentrycare-ehr-lab via Samba NetBIOS)
  MAC vendor hint: VirtualBox / VMware hypervisor OUI prefix confirming virtualized segment
  ```

### 1.1 Lab Topology-Diagram Notes (For Draw.io / Final PDF Figure)

Draw the network topology using these exact visual elements:

- **Outer dashed boundary:** Label `Isolated Host-Only Segment: 192.168.56.0/24 — No NAT / No Internet Egress`.
- **Center switch icon:** Host-Only Virtual Switch (Layer 2 broadcast domain, 1 hop between all VMs).
- **Color tags:** Green for scanner (`.100`), Amber for simulated public-facing host (`.10`), Red/Blue for internal-only hospital hosts (`.20`, `.30`, `.40`).
- **Simple text layout reference:**

```text
           No Internet / No Bridged Adapter (RoE Isolated Boundary)
                                      │
                        (Blocked / Absent Gateway)
                                      │
        ┌─────────────────────────────┴──────────────────────────────┐
        │         Host-Only Virtual Switch — 192.168.56.0/24         │
        └───────┬─────────────┬──────────────┬──────────────┬────────┘
                │             │              │              │
   192.168.56.100  192.168.56.10  192.168.56.20  192.168.56.30  192.168.56.40
   kali-auditor    sentrycare-    sentrycare-    sentrycare-    sentrycare-
   (Scanner VM)    web-lab        ehr-lab        db-lab         mgmt-lab
                   21, 443, 8080  22, 445        3306           53/udp, 123/udp
```

---

## 2. Comparison of Topology-Mapping Methods

| Criterion | (A) `traceroute` / `mtr` | (B) Nmap `--traceroute -O` + Discovery | (C) Passive Capture (`tcpdump` / Wireshark) |
| :--- | :--- | :--- | :--- |
| **Map Completeness** | **Low.** Only traces hosts typed manually; gives zero port, service, or OS details | **High.** Discovers live hosts, open ports, OS guesses, and hop paths in one pass | **Moderate on local L2 only.** Spots chatty hosts, MACs, and names on the same broadcast domain; **zero visibility** across routers or into quiet hosts |
| **Stealth** | **Low to moderate.** Unusual TTL-expiring UDP/ICMP probes show up in firewall/IDS logs | **Lowest.** Active ping sweep, OS probes, and port packets trigger IDS/firewall alerts clearly | **Highest (completely silent).** Sends zero packets; impossible for target firewalls or IDS to detect |
| **ICMP Dependence** | **High** (default UDP/ICMP modes rely on ICMP `Time Exceeded`; TCP mode `-T` lowers this) | **Moderate.** On a local L2 LAN, ARP works without ICMP; across routers, `-O` and `--traceroute` weaken if ICMP is blocked | **Zero.** Works purely from ARP, mDNS, and NetBIOS broadcasts even when ICMP is 100% blocked |
| **Maintenance Effort (As Hosts Change)** | **High.** Must manually re-run and update diagrams every time a host is added/removed | **Low.** Re-running one saved command updates the host/OS/hop list automatically | **Low to moderate.** Long-running capture can watch new ARP speakers passively, but someone must review pcaps and prune retired hosts |

---

## 3. Accuracy vs. Ground-Truth VM Network Adapters

**Ground-truth adapter configuration:** 4 target VMs (`192.168.56.10`, `.20`, `.30`, `.40`) plus scanner (`.100`), all attached to **one flat host-only virtual switch** (`192.168.56.0/24`, **1 Layer 2 hop**, **0 intermediate routers**).

**Status:** All counts below are **BASELINE ESTIMATE - REPLACE AFTER LAB RUN**.

| Mapping Method | Ground-Truth Hosts (Target VMs) | Hosts Found | Missing Hosts | Extra Inferred Hops | Wrong Segments | Main Error Cause |
| :--- | :---: | :---: | :---: | :---: | :---: | :--- |
| **(A) `traceroute` / `mtr`** | 4 | 2 to 3 | **1 to 2** (hosts omitted from manual command or dropping ICMP) | **0 to 1** (timeout `* * *` rows look like an unknown router hop) | **0** (or 1 misread if timeouts appear) | Manual host-list bias + ICMP `Time Exceeded` drops |
| **(B) Nmap `--traceroute -O` + Discovery** | 4 | **4** | **0** (local ARP + `-Pn` covers subnet; could miss 1 if host-firewalled on L3) | **0** (rarely 1 fake hop if firewall rewrites TTL) | **0** | OS guess inaccuracy on patched/virtualized kernels rather than wrong subnet |
| **(C) Passive Broadcast Capture (`tcpdump` / Wireshark)** | 4 | 2 to 3 | **1 to 2** (quiet DB VM `.30` if no broadcast occurs during short capture) | **0** (never fabricates router hops) | **0** (sees local L2 broadcast domain only) | Capture duration too short; cannot observe silent or routed subnets |

---

## 4. Attack-Surface List (Externally Reachable Services Ranked by Exposure)

In a real deployment of SentryCare Hospital, **only carefully hardened patient-facing web services** should be reachable externally—internal clinical, admin, and database services belong behind firewalls/VPNs. Below is the lab replica's exposed service surface ranked from **highest practical external exposure/risk to lowest** (combining `HTTP/HTTPS`, `DNS`, `SSH`, `SMB`, and companion replica ports noted in Tasks 1, 4, and 5):

| Exposure Rank | Service & Port | Replica Host | Exposure Scope | Why Ranked Here & Required Hardening |
| :---: | :--- | :--- | :--- | :--- |
| **1 (Highest)** | **HTTP/HTTPS Portal (`443/tcp`, plus Tomcat `8080/tcp`)** | `192.168.56.10` | Intended public-facing entry point | Broadest unauthenticated user attack surface (hosts custom appointment app `GT-10`, Tomcat manager `GT-04`, TLS 1.0/1.1 `GT-06`, missing headers `GT-05`). **Action:** Keep only `443/tcp` public (TLS 1.2/1.3 + headers + server-side auth); move Tomcat `8080` internal-only and disable default creds. |
| **2 (High)** | **Legacy FTP (`21/tcp`, `vsftpd 2.3.4`)** | `192.168.56.10` | Co-located on web replica (should **not** be public) | Critical CVE (`CVE-2011-2523`) plus anonymous login (`GT-02`) on the edge host. **Action:** Remove plain FTP completely; replace with restricted SFTP if file transfer is required. |
| **3 (High)** | **SMB File Sharing (`445/tcp`)** | `192.168.56.20` | Internal east-west only (**never expose externally**) | High lateral-movement and ransomware risk; Samba version and weak signing (`GT-03`, `CVE-2017-7494`). **Action:** Block `445/tcp` at perimeter firewall, enforce SMB signing, restrict internal shares by role, and patch Samba. |
| **4 (Medium-High)** | **SSH Remote Admin (`22/tcp`)** | `192.168.56.20` | Admin-only (**should not be open to internet**) | Direct remote shell target if `PermitRootLogin` and password login are enabled (`GT-07`, `CVE-2018-15473`). **Action:** Allow only from management VPN/jump host with key-based auth and MFA/fail2ban. |
| **5 (Medium)** | **DNS (`53/udp`, `53/tcp`)** | `192.168.56.40` | Public authoritative only (recursion internal-only) | Needed for domain resolution, but misconfigured DNS allows zone-transfer leaks or amplification abuse if open recursively. **Action:** Separate authoritative vs. recursive DNS, disable zone transfers (`AXFR`) to untrusted IPs, keep patched. |
| **6 (Internal Only)** | **Database (`3306/tcp`) & NTP (`123/udp`)** | `.30` / `.40` | Strictly internal backbone | Clinical DB should never be reachable from outside or general workstations (`GT-08`); NTP should serve internal hosts only (`CIS-07` NIC/NPL upstream). **Action:** Bind DB to internal app subnet/localhost and restrict NTP ACLs. |

---

## 5. Assessment of ICMP Blocking at a Firewall and Fallback Mapping Method

### 5.1 What Breaks When a Firewall Blocks ICMP

On real hospital networks, perimeter firewalls frequently drop incoming ICMP Echo Requests (`Type 8`), outgoing ICMP `Time Exceeded` (`Type 11`), and `Port Unreachable` (`Type 3 Code 3`):

- **`ping` and default `nmap -sn` fail** across routed boundaries—live servers look falsely "down."
- **Default `traceroute` and `mtr` print endless `* * *` lines**, creating fake missing hops and hiding the real router path.
- **UDP scans degrade severely** because closed ports lose their ICMP `Port Unreachable` feedback and turn into `open|filtered` noise (see Task 4, Section 6).
- **OS fingerprinting (`-O`) loses accuracy** when ICMP probe replies are suppressed.

### 5.2 Recommended Fallback Mapping Method

Instead of trusting ICMP alone, combine **`nmap -Pn` with a targeted TCP port list** plus **passive broadcast/traffic capture**:

```bash
# 1. Active fallback (skips ICMP host discovery; probes realistic TCP ports politely)
sudo nmap -Pn -sS -T2 -p 21,22,53,80,443,445,3306,8080 192.168.56.0/24 -oN ./results/t8_fallback_Pn.txt

# 2. TCP traceroute fallback on an allowed web port (443) if router hops are needed
sudo traceroute -T -p 443 -n 192.168.56.10

# 3. Passive local discovery (zero ICMP needed — captures ARP, mDNS, NetBIOS silently)
sudo tcpdump -i eth1 -n -c 200 'arp or port 5353 or port 137 or port 138' -w ./results/t8_fallback_passive.pcap
```

**Why this fallback works:**
- `-Pn` prevents Nmap from skipping a live server just because ICMP Echo is blocked.
- Using a **short focused port list** keeps scan traffic fast, quiet, and compliant with `RoE.md` (no DoS or huge noise bursts).
- TCP traceroute (`-T -p 443`) follows normal permitted firewall rules to reveal hops even when UDP/ICMP `traceroute` fails.
- Passive `ARP` / `mDNS` / `NetBIOS` capture catches local Layer 2 hosts completely invisible to ICMP—even hosts that drop every single active TCP probe.

---

## 6. Task 8 Post-Lab Replacement Steps

1. Run `traceroute`/`mtr` (Section 1A), `nmap -O --traceroute` (Section 1B), and the 200-packet passive capture (Section 1C) inside `kali-auditor-192511064`.
2. Export your actual host-only adapter settings (`ip a` / VirtualBox Host-Only Manager screenshot) as the ground-truth reference.
3. Update the Accuracy-vs-Ground-Truth table (Section 3) with exact missing-host, extra-hop, and wrong-segment counts.
4. Draw the final clean topology diagram (matching Section 1.1) and replace all `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` markers with measured output.


---

## Task 9: Integrated Vulnerability Assessment and Prioritization (6 Marks)

| Field | Detail |
| :--- | :--- |
| Student Name | Purushothaman V |
| Registration Number | 192511064 |
| Institution | SIMATS Engineering |
| Course | ITA1424 — Ethical Hacking |
| Target Environment | SentryCare Multi-Specialty Hospital (Krishnagiri) — Isolated Lab Replica (`192.168.56.0/24`) |
| Assessment Window | 30 December 2026 – 06 January 2027 (7-Day / 1-Week Window, IST) |
| Merged Scope | All unique candidate findings consolidated from Tasks 1–8 (`15` master entries) |
| Data Status Notice | **All sample counts, CVSS values, EPSS-style estimates, risk scores, and rankings below are `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` until real task outputs are merged.** |

---

## 1. Scoring Method Definitions

To compare technical severity against real hospital risk, every merged finding is scored three different ways:

- **(A) CVSS-Only Base Score (`0.0` – `10.0`):** Uses published NVD CVSS v3.1 base scores for known CVEs and equivalent baseline CVSS v3.1 estimates for configuration/logic flaws. Ignores network placement and hospital-specific context.
- **(B) Hospital-Tuned Likelihood × Impact Risk Matrix (`1` – `25`):**
  - **Likelihood (`1` – `5`):** `1` = Rare/hard to reach, `2` = Unlikely/internal with prerequisites, `3` = Possible/internal LAN or partial exposure, `4` = Likely/easy auth or exposed config, `5` = Very likely/trivial unauthenticated edge access.
  - **Hospital Impact (`1` – `5`):** `1` = Negligible info, `2` = Minor hardening/noise, `3` = Moderate service/data risk, `4` = High unauthorized access or CERT-In/legal gap, `5` = Critical PHI breach, root compromise, or clinical care disruption.
  - Formula: `Hospital Risk Score = Likelihood × Impact` (bands: `20–25` Critical, `15–19` High, `9–14` Medium, `1–8` Low).
- **(C) EPSS-Style Exploitability / Threat-Intel-Adjusted Priority (`0` – `100`):** Combines technical severity, estimated real-world exploitability probability (`EPSS_est`, `0.00–1.00`), exposure placement (`Exposure`: `1.0` edge portal, `0.5` internal LAN, `0.2` management/local), and hospital data sensitivity (`HDI`: `1.0` PHI/clinical/root, `0.8–0.9` admin/SSH/Tomcat, `0.6` internal/TLS/logic, `0.3` metadata/low hardening):
  $$\text{Adjusted Score} = \left(\frac{\text{CVSS}}{10} \times 40\right) + (\text{EPSS}_{\text{est}} \times 35) + (\text{Exposure} \times 15) + (\text{HDI} \times 10)$$
  *Note:* FIRST.org EPSS officially publishes scores only for CVEs. For non-CVE misconfigurations and custom app logic (`F-02`–`F-10`, `F-14`, `F-15`), `EPSS_est` is a documented **estimated exploitability equivalent** so all 15 findings can be ranked on one consistent scale.

---

## 2. Merged Master Vulnerability Table (Tasks 2–8 Combined)

**Status:** Every count, CVSS value, `EPSS_est` value, and score below is **`BASELINE ESTIMATE - REPLACE AFTER LAB RUN`**.

| ID | Host & Port | Finding Summary | CVE / CWE Ref | Source Task(s) | (A) CVSS Base | (B) L × I = Score | (C) EPSS_est / Exp / HDI → Adj. Score |
| :--- | :--- | :--- | :--- | :--- | :---: | :---: | :---: |
| `F-01` | `192.168.56.10:21` | Outdated `vsftpd 2.3.4` backdoor version (`GT-01`) | `CVE-2011-2523` | T1, T2, T4, T5, T6, T8 | **9.8** | `5 × 5 =` **25** | `0.92 / 1.0 / 1.0 →` **96.4** |
| `F-02` | `192.168.56.10:21` | Anonymous FTP login allowed (`GT-02`) | `CWE-284` | T1, T2, T4, T5, T6, T8 | **7.5** | `5 × 3 =` **15** | `0.70 / 1.0 / 0.6 →` **75.5** |
| `F-03` | `192.168.56.20:445` | Weak SMB signing — not required (`GT-03`) | `CWE-345` | T1, T4, T5, T6, T8 | **5.3** | `2 × 3 =` **6** | `0.15 / 0.5 / 0.6 →` **40.0** |
| `F-04` | `192.168.56.10:8080` | Default Apache Tomcat Manager creds (`GT-04`) | `CWE-798` | T1, T2, T5, T6, T7, T8 | **8.8** | `5 × 4 =` **20** | `0.80 / 1.0 / 0.9 →` **87.2** |
| `F-05` | `192.168.56.10:443` | Missing HTTP security headers (`GT-05`) | `CWE-693` | T1, T2, T5, T6, T7 | **4.3** | `3 × 2 =` **6** | `0.25 / 1.0 / 0.3 →` **44.0** |
| `F-06` | `192.168.56.10:443` | Legacy TLS 1.0 / 1.1 enabled (`GT-06`) | `CWE-327` | T1, T2, T5, T6, T7 | **5.9** | `3 × 3 =` **9** | `0.20 / 1.0 / 0.6 →` **51.6** |
| `F-07` | `192.168.56.20:22` | SSH root & password login enabled (`GT-07`) | `CWE-269 / CWE-307` | T1, T5, T6, T8 | **7.5** | `4 × 4 =` **16** | `0.50 / 0.5 / 0.8 →` **63.0** |
| `F-08` | `192.168.56.30:3306` | Outdated MySQL 5.7.29 exposed on LAN (`GT-08`) | `CWE-284` | T1, T4, T5, T6, T8 | **7.5** | `3 × 5 =` **15** | `0.35 / 0.5 / 1.0 →` **59.8** |
| `F-09` | `192.168.56.40` (OS) | NTP drift & under 180-day log retention (`GT-09`) | `CWE-778` (CERT-In) | T1, T4, T8 | **4.3** | `3 × 4 =` **12** | `0.10 / 0.2 / 0.6 →` **29.7** |
| `F-10` | `192.168.56.10:443` | Horizontal IDOR on custom appointment app (`GT-10`) | `CWE-639` | T1, T3, T7, T8 | **8.6** | `5 × 5 =` **25** | `0.85 / 1.0 / 1.0 →` **89.2** |
| `F-11` | `192.168.56.10:8080` | Apache Tomcat 9.0.30 AJP Ghostcat risk | `CVE-2020-1938` | T5, T6, T8 | **9.8** | `4 × 5 =` **20** | `0.88 / 1.0 / 1.0 →` **95.0** |
| `F-12` | `192.168.56.20:445` | Samba 4.5.8 remote code execution risk | `CVE-2017-7494` | T5, T6, T8 | **9.8** | `3 × 5 =` **15** | `0.65 / 0.5 / 1.0 →` **79.4** |
| `F-13` | `192.168.56.20:22` | OpenSSH 7.6p1 username enumeration | `CVE-2018-15473` | T5, T6, T8 | **5.3** | `2 × 2 =` **4** | `0.18 / 0.5 / 0.3 →` **38.0** |
| `F-14` | `192.168.56.10` (Web) | Exposed metadata, roster hint & dir listing | `CWE-200 / CWE-548` | T2, T3, T7 | **5.3** | `4 × 2 =` **8** | `0.45 / 1.0 / 0.3 →` **55.0** |
| `F-15` | `192.168.56.10:443` | Past-date booking & negative ID logic flaw | `CWE-20 / CWE-840` | T7 | **6.5** | `4 × 3 =` **12** | `0.60 / 1.0 / 0.6 →` **68.0** |

*Total merged unique findings (`BASELINE ESTIMATE - REPLACE AFTER LAB RUN`):* `15` (`10` Task 1 ground-truth items `F-01`–`F-10` + `5` additional findings surfaced across Tasks 2–8: `F-11`–`F-15`).

---

## 3. Complete Ranked Lists — Approaches (A), (B), and (C)

*Tie-breaking rules:* **(A)** CVSS descending, then Finding ID. **(B)** Risk Score descending, then Impact descending, then CVSS descending, then ID. **(C)** Adjusted Score descending, then ID. All rankings below are **`BASELINE ESTIMATE - REPLACE AFTER LAB RUN`**.

| Rank | (A) CVSS-Only Ranking | (B) Hospital L × I Risk Ranking | (C) EPSS-Adjusted Priority Ranking |
| :---: | :--- | :--- | :--- |
| **1** | `F-01` (9.8) — `vsftpd 2.3.4` | `F-01` (25 = 5×5) — `vsftpd 2.3.4` | `F-01` (96.4) — `vsftpd 2.3.4` |
| **2** | `F-11` (9.8) — Tomcat Ghostcat | `F-10` (25 = 5×5) — Custom App IDOR | `F-11` (95.0) — Tomcat Ghostcat |
| **3** | `F-12` (9.8) — Samba 4.5.8 SambaCry | `F-11` (20 = 4×5) — Tomcat Ghostcat | `F-10` (89.2) — Custom App IDOR |
| **4** | `F-04` (8.8) — Default Tomcat Creds | `F-04` (20 = 5×4) — Default Tomcat Creds | `F-04` (87.2) — Default Tomcat Creds |
| **5** | `F-10` (8.6) — Custom App IDOR | `F-07` (16 = 4×4) — SSH Root/Password | `F-12` (79.4) — Samba 4.5.8 SambaCry |
| **6** | `F-02` (7.5) — Anonymous FTP | `F-12` (15 = 3×5) — Samba 4.5.8 SambaCry | `F-02` (75.5) — Anonymous FTP |
| **7** | `F-07` (7.5) — SSH Root/Password | `F-08` (15 = 3×5) — Exposed MySQL 5.7.29 | `F-15` (68.0) — Past-Date / Neg. ID |
| **8** | `F-08` (7.5) — Exposed MySQL 5.7.29 | `F-02` (15 = 5×3) — Anonymous FTP | `F-07` (63.0) — SSH Root/Password |
| **9** | `F-15` (6.5) — Past-Date / Neg. ID | `F-09` (12 = 3×4) — NTP / 180-Day Logs | `F-08` (59.8) — Exposed MySQL 5.7.29 |
| **10** | `F-06` (5.9) — Legacy TLS 1.0/1.1 | `F-15` (12 = 4×3) — Past-Date / Neg. ID | `F-14` (55.0) — OSINT Metadata / Dir |
| **11** | `F-03` (5.3) — Weak SMB Signing | `F-06` (9 = 3×3) — Legacy TLS 1.0/1.1 | `F-06` (51.6) — Legacy TLS 1.0/1.1 |
| **12** | `F-13` (5.3) — OpenSSH User Enum | `F-14` (8 = 4×2) — OSINT Metadata / Dir | `F-05` (44.0) — Missing HTTP Headers |
| **13** | `F-14` (5.3) — OSINT Metadata / Dir | `F-03` (6 = 2×3) — Weak SMB Signing | `F-03` (40.0) — Weak SMB Signing |
| **14** | `F-05` (4.3) — Missing HTTP Headers | `F-05` (6 = 3×2) — Missing HTTP Headers | `F-13` (38.0) — OpenSSH User Enum |
| **15** | `F-09` (4.3) — NTP / 180-Day Logs | `F-13` (4 = 2×2) — OpenSSH User Enum | `F-09` (29.7) — NTP / 180-Day Logs |

---

## 4. Top-10 Comparison and Ranking Disagreements

### 4.1 Side-by-Side Top-10 Membership (`BASELINE ESTIMATE - REPLACE AFTER LAB RUN`)

- **Present in all three Top-10 lists (`9` findings):** `F-01`, `F-11`, `F-12`, `F-04`, `F-10`, `F-02`, `F-07`, `F-08`, and `F-15`:
  - Rank A Top 10: `F-01, F-11, F-12, F-04, F-10, F-02, F-07, F-08, F-15, F-06`
  - Rank B Top 10: `F-01, F-10, F-11, F-04, F-07, F-12, F-08, F-02, F-09, F-15`
  - Rank C Top 10: `F-01, F-11, F-10, F-04, F-12, F-02, F-15, F-07, F-08, F-14`
- **Only the `#10` slot rotates:**
  - CVSS-only puts **`F-06` (Legacy TLS 1.0/1.1)** at `#10`.
  - Hospital L × I swaps in **`F-09` (NTP Drift & Under 180-Day Logs)** at `#9` and pushes `F-06` down to `#11`.
  - EPSS-adjusted swaps in **`F-14` (OSINT Metadata & Directory Listing)** at `#10` and pushes `F-06` to `#11` and `F-09` back to `#15`.

### 4.2 Explanation of Key Ranking Disagreements

1. **Internal Critical CVE Drops: `F-12` (Samba 4.5.8 `CVE-2017-7494`)**
   - **CVSS-only:** `#3` (`9.8`), tied with `F-01` and `F-11`.
   - **Hospital L × I:** Drops to **`#6`** (`15 = 3×5`). **EPSS-adjusted:** Drops to **`#5`** (`79.4`).
   - **Why:** CVSS assumes default worst-case network reachability (`AV:N`). In the SentryCare hospital layout, SMB (`445/tcp`) sits on the internal EHR server (`192.168.56.20`) rather than the public patient portal edge—so an external attacker cannot touch it directly without first compromising another host or VPN. That lowers real-world likelihood below edge flaws like `F-10` and `F-04`.
2. **Edge Logic Flaw Rises: `F-10` (Custom App Horizontal IDOR)**
   - **CVSS-only:** `#5` (`8.6`), sitting below four infrastructure findings.
   - **Hospital L × I:** Jumps to **`#2`** (`25 = 5×5`, tied top score with `F-01`). **EPSS-adjusted:** Jumps to **`#3`** (`89.2`).
   - **Why:** `F-10` has no public CVE, sits straight on the main patient-facing portal (`443/tcp`), requires only one ordinary logged-in patient account, and leaks another patient's health record by changing one URL parameter. In a hospital, direct patient-privacy exposure carries maximum impact.
3. **Compliance Gap Diverges Sharply: `F-09` (NTP Drift & Under 180-Day Logs)**
   - **CVSS-only:** `#15` (`4.3`). **EPSS-adjusted:** `#15` (`29.7`) because there is no remote exploit script for a wrong clock or short log rotation.
   - **Hospital L × I:** Jumps six places up to **`#9`** (`12 = 3×4`).
   - **Why:** Under India's **CERT-In Directions (28 April 2022)**, 180-day log retention and NIC/NPL NTP sync are mandatory. During a real breach, missing or unsynced logs ruin forensic investigation and cause direct regulatory non-compliance—something exploitability scores never capture.
4. **Low-Severity Recon Exposure Rises in EPSS: `F-14` (OSINT Metadata & Directory Listing)**
   - **CVSS-only:** `#13` (`5.3`). **Hospital L × I:** `#12` (`8`). **EPSS-adjusted:** Rises to **`#10`** (`55.0`).
   - **Why:** Because it sits directly on the public edge and needs zero authentication or skill to harvest, it carries higher practical likelihood (`EPSS_est = 0.45`) for enabling phishing pretexts and mapping internal routes than internal-only `F-03` or `F-13`.

**Takeaway:** Never patch blindly from raw CVSS numbers alone. Combining **Hospital L × I** (catches PHI privacy & CERT-In gaps) with **EPSS-adjusted scoring** (catches active edge exploitability) gives a much smarter fix queue.

---

## 5. End-to-End Assessment Pipeline Diagram & 7-Day Time Budget

### 5.1 Pipeline Flow Diagram

```text
┌───────────────────┐     ┌────────────────────┐     ┌─────────────────────┐
│  1. RoE & Recon   │────→│  2. Host/Port Scan │────→│ 3. Service / Web /  │
│  Tasks 2 & 3      │     │  Tasks 4 & 8       │     │    CIS Enumeration  │
│  OSINT, DNS, Dork │     │  -sn, -sT/-sS/-sU  │     │ Tasks 1, 5, 6, 7    │
└───────────────────┘     └────────────────────┘     │ -sV, NSE, Scanners, │
                                                     │ Proxy, checklist.md │
                                                     └──────────┬──────────┘
                                                                │
┌───────────────────┐     ┌────────────────────┐                │
│ 5. Report & Reset │←────│ 4. Triage & Score  │←───────────────┘
│ RoE Cleanup       │     │ Task 9             │
│ Exec Summary, Top │     │ Deduplicate, TP/FP │
│ 5 Fixes, Snapshot │     │ CVSS + L×I + EPSS  │
└───────────────────┘     └────────────────────┘
```

### 5.2 Day-by-Day Time Budget (Sums to Exactly 7 Days / 1 Week)

Aligned directly with the `RoE.md` engagement window (**30 December 2026 – 06 January 2027**, within permitted hours `08:00–22:00 IST`):

| Day | Date (IST) | Pipeline Stage | Planned Tasks / Deliverables | Planned Hours (`BASELINE`) | Share of 7-Day Plan |
| :---: | :--- | :--- | :--- | :---: | :---: |
| **Day 1** | 30 Dec 2026 | Setup & Isolation | Finalize `RoE.md`, verify host-only `192.168.56.0/24` isolation, snapshot all 4 VMs, verify NTP | 4.0 hrs | 1 day |
| **Day 2** | 31 Dec 2026 | Recon & OSINT | Execute Task 2 (passive/semi-passive/active) and Task 3 (dorks, Maltego CE, Recon-ng offline seed) | 5.0 hrs | 1 day |
| **Day 3** | 01 Jan 2027 | Discovery & Topology | Execute Task 4 (`-sT`, `-sS`, `-sU`, `-T2`/`-T3`/`-T4`, Wireshark) and Task 8 (`traceroute`, `-O`, passive pcap) | 5.0 hrs | 1 day |
| **Day 4** | 02 Jan 2027 | Enumeration & CIS Audit | Execute Task 1 (`checklist.md` 10-item manual audit) and Task 5 (banners, `-sV`/`-A`, NSE, CVE lookup) | 5.5 hrs | 1 day |
| **Day 5** | 03 Jan 2027 | Automated & Web Scans | Execute Task 6 sequentially (Nuclei → Nessus Essentials → OpenVAS) and Task 7 (Nikto, ZAP, manual proxy) | 6.0 hrs | 1 day |
| **Day 6** | 04 Jan 2027 | Triage & Prioritization | Deduplicate findings, separate TP/FP, populate Task 9 master table, CVSS / L×I / EPSS rankings | 4.5 hrs | 1 day |
| **Day 7** | 05–06 Jan 2027 | Final Report & Reset | Sanitize evidence, finalize Executive Summary & Top-5 fixes in `report.md`, revert all VMs to clean snapshots | 4.0 hrs | 1 day |
| **Total** | **7-Day Window** | **End-to-End** | **Tasks 1–9 + `RoE.md` + `checklist.md` + `vuln_pipeline.sh` + `sentrycare-marker-check.yaml`** | **34.0 hrs** | **7 days (1 week)** |

*(Note: calendar dates `30 Dec 2026` through `06 Jan 2027` fit the 7-day / 168-hour RoE window ending at `23:59 IST` on 06 Jan 2027; Day 7 spans final write-up and snapshot revert before automatic expiry.)*

---

## 6. Design Decision Table (Choices Made Across Tasks 1–8)

| # | Decision | Source Task | Justification | What-If-Not (Consequence of Choosing Otherwise) |
| :---: | :--- | :---: | :--- | :--- |
| **1** | **Host-only isolated subnet (`192.168.56.0/24`) with synthetic data & clean snapshots** | RoE / T1 | Guarantees zero live hospital impact, zero real PHI exposure, fast rollback, and full compliance with Indian IT Act 2000 & CERT-In rules | Bridged/live testing risks clinical device disruption, accidental real-data leakage, and Section 43/66/66F legal exposure |
| **2** | **Combine manual checklist (`checklist.md`) + automated wrapper (`vuln_pipeline.sh`) + targeted app logic review** | T1 | Automated scripts catch network/banner flaws fast, checklists catch internal OS/CERT-In gaps (`F-09`), and dual-account manual checks catch custom IDOR (`F-10`) | Relying on one method alone leaves major blind spots (e.g., `60%` coverage estimate for automation only, `0%` on custom app logic) |
| **3** | **Local offline `./osint_seed/` fixtures instead of querying live hospital domains or staff social accounts** | T2 / T3 | Keeps OSINT/dork/Maltego/Recon-ng exercises safe, repeatable, and legal without profiling real employees | Pointing OSINT tools at a live hospital risks violating privacy boundaries and exceeding a standard VA RoE without a separate addendum |
| **4** | **Scoped UDP port list (`53,67,68,69,123,161,500,514`) with `--max-retries 3 --scan-delay 50ms --host-timeout 10m`** | T4 | Cuts 10%-loss false `open|filtered` rate from `19.0%` down to `0.13%` while avoiding hours-long hangs and ICMP flooding | Default full 65,535-port UDP scans take hours, flood fragile targets, and fill reports with ambiguous `open|filtered` noise |
| **5** | **Use protocol-aware NSE scripts + internal `dpkg` check instead of trusting raw banners** | T5 | Defeats deliberate re-bannering (e.g., `CustomWeb/1.0`) and catches Ubuntu/Debian security backports accurately | Trusting raw banners alone causes missed flaws on spoofed servers and false-positive CVE alarms on backported packages |
| **6** | **Run automated scanners sequentially (Nuclei → Nessus → OpenVAS) instead of in parallel** | T6 | Protects 4-core CPU/RAM (`~5.5–7.9 GB` combined peak) and prevents `256 kbit/s` link congestion that causes timeouts | Parallel scanning saturates RAM/bandwidth, triples completion delays on slow links, and causes silent false negatives |
| **7** | **Put manual proxy / business-logic review before or alongside a low-rate ZAP Active Scan (excluding `/logout`, `/delete`)** | T7 | Prevents destructive crawl resets and guarantees human time is spent on `A01` IDOR and `A06` past-date/negative-ID flaws | Running aggressive active scans first wastes time on noise, breaks sessions/test data, and completely misses business-logic defects |
| **8** | **Pair `nmap -Pn` scoped port list with passive `ARP`/`mDNS`/`NetBIOS` capture when ICMP is blocked** | T8 | Discovers firewalled hosts that drop ping probes and reveals silent local L2 devices with zero probe noise | Relying on `ping` or default `traceroute` marks live filtered hosts falsely down and fills topology maps with `* * *` gaps |

---

## 7. Final Report — Executive Summary

An authorized, non-destructive security assessment and CIS-style baseline audit was conducted for the **SentryCare Multi-Specialty Hospital (Krishnagiri) isolated lab replica** (`192.168.56.0/24`) over a **7-day window (30 December 2026 – 06 January 2027, IST)** under written Rules of Engagement (`RoE.md`, Document ID `ROE-ITA1424-A1-192511064`). All testing used synthetic data only, with zero Denial-of-Service probes, zero brute-force attacks, and zero external network contact, in alignment with the **Indian IT Act, 2000** (Sections 43, 66, 66B–66F) and **CERT-In Directions (28 April 2022)**.

Combining manual auditing (`checklist.md`), passive/active reconnaissance, Nmap discovery, protocol-aware NSE enumeration, three automated scanners (Nessus Essentials, OpenVAS/GVM, and Nuclei with a custom template), web-app scanning (Nikto, OWASP ZAP, manual proxy review), and topology mapping produced a consolidated baseline of **15 unique findings (`BASELINE ESTIMATE - REPLACE AFTER LAB RUN`)** across four replica VMs.

**Overall Risk Posture (`BASELINE ESTIMATE - REPLACE AFTER LAB RUN`):** **High / Critical on the simulated patient-facing edge host (`192.168.56.10`)**. The single biggest exposure theme is mixing legacy or default-configured admin services (`vsftpd 2.3.4`, anonymous FTP, Tomcat Manager defaults) onto the same host as the custom appointment portal, compounded by a custom authorization bug (`F-10` IDOR) that automated scanners completely miss. Internally, SSH password/root access, exposed outdated MySQL, outdated Samba, and CERT-In logging/NTP gaps (`F-09`) weaken containment and forensic readiness.

Prioritizing remediation using **Hospital L × I Risk** alongside **EPSS-adjusted exploitability** rather than raw CVSS alone ensures the hospital fixes immediate edge patient-data threats first, isolates internal infrastructure next, and closes regulatory compliance gaps promptly.

---

## 8. Top-5 Remediation Recommendations (Mapped Explicitly to Finding IDs)

| Priority | Remediation Recommendation | Finding ID(s) Closed | Expected Risk Reduction & Verification Step |
| :---: | :--- | :--- | :--- |
| **1** | **Decommission Legacy FTP on the Edge Host:** Stop and remove `vsftpd 2.3.4` (`21/tcp`), disable anonymous access completely, and use restricted key-based SFTP only if file transfer is strictly required. | **`F-01`**, **`F-02`** | Eliminates the #1-ranked Critical backdoor CVE (`CVE-2011-2523`) and unauthenticated FTP exposure. *Verify:* `nmap -sV -p 21 192.168.56.10` shows `closed`/`filtered`. |
| **2** | **Fix Custom Appointment App Authorization & Input Validation:** Enforce server-side session ownership checks on `/appointments/view?id=` (return `403`/`404` for non-owned records), reject past dates and negative IDs on the server, and add role-based tests to CI. | **`F-10`**, **`F-15`** | Closes direct synthetic PHI leakage (Top-2 Hospital Risk) and booking logic abuse missed by automated scanners. *Verify:* Re-test with `patient_a` requesting `patient_b`'s record ID and past date via proxy. |
| **3** | **Upgrade & Isolate Apache Tomcat Manager:** Upgrade Tomcat from `9.0.30` to current patched `9.0.x` (past `9.0.31+`), disable or localhost-bind the AJP connector, remove default manager credentials, and move `8080/tcp` behind internal admin VPN only. | **`F-04`**, **`F-11`** | Eliminates both default-credential takeover and Ghostcat (`CVE-2020-1938`). *Verify:* External/subnet check on `8080/tcp` is blocked and patched version verified via internal config. |
| **4** | **Segment, Patch & Harden Internal EHR / Database Hosts:** Restrict `445/tcp` (Samba) and `3306/tcp` (MySQL) strictly to internal app subnets, upgrade Samba past `4.5.10+` with mandatory SMB signing, upgrade MySQL past `5.7`, and enforce SSH key-only login (`PermitRootLogin no`, `PasswordAuthentication no`). | **`F-03`**, **`F-07`**, **`F-08`**, **`F-12`**, **`F-13`** | Removes lateral-movement, SambaCry (`CVE-2017-7494`), DB exposure, and SSH brute-force/enum risks in one internal hardening sprint. *Verify:* Re-run `checklist.md` `CIS-01`, `CIS-03`, `CIS-04`, `CIS-05` + safe NSE scripts. |
| **5** | **Harden HTTPS Edge Hygiene & Close CERT-In Logging/NTP Gaps:** Disable TLS 1.0/1.1 (enforce TLS 1.2/1.3), add `HSTS`, `CSP`, `X-Frame-Options`, `X-Content-Type-Options`, strip directory listings/document metadata, and configure NIC/NPL NTP sync (IST) plus rolling 180-day log retention. | **`F-05`**, **`F-06`**, **`F-09`**, **`F-14`** | Fixes remaining transport/header/OSINT leaks and restores forensic & CERT-In 2022 compliance (`CIS-07`, `CIS-08`). *Verify:* Re-run `sentrycare-marker-check.yaml`, `ssl-enum-ciphers`, and `timedatectl` + logrotate check. |

*Coverage check:* Together, these **Top-5 recommendations close all `15` merged findings** (`F-01` through `F-15`), giving a clear, practical fix roadmap ordered by real hospital impact rather than scanner noise.

---

## 9. Task 9 Post-Lab Replacement Steps

1. Merge final verified findings from Tasks 1–8 into the Master Vulnerability Table (Section 2), dropping any false positives and adding any newly observed flaws.
2. Check published FIRST.org EPSS scores for real CVEs found on your VMs and replace `EPSS_est` values and baseline `CVSS`, `L × I`, and Adjusted Scores.
3. Re-sort Sections 3 and 4 from your actual data and verify whether the ranking disagreements shift.
4. Update the Day-by-Day table hours (Section 5.2) with actual lab time spent and remove every `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` label before exporting the final assignment PDF.


---

## Task 10: Re-apply and Adapt the Vulnerability-Identification Methodology (8 Marks)

| Field | Detail |
| :--- | :--- |
| Student Name | Purushothaman V |
| Registration Number | 192511064 |
| Institution | SIMATS Engineering |
| Course | ITA1424 — Ethical Hacking |
| Expanded Scenario | SentryCare Replica **PLUS** a **cloud-hosted patient portal** (staging/replica tenant) **AND 10 networked infusion-pump stand-ins** (IoMT / biomedical device emulators on an isolated VLAN/segment) |
| Original Baseline | Tasks 1–9 (`192.168.56.0/24` offline 4-VM replica, `RoE.md`, `checklist.md`, `vuln_pipeline.sh`) |
| Assessment Window | 7-Day Academic Window (30 December 2026 – 06 January 2027, IST) |
| Data Status Notice | **All sample counts, timings, emulator notes, and test results below are `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` until real cloud-staging or pump-emulator runs are pasted in.** |

---

## 1. Scenario Change & Invalidated Task 1–9 Assumptions

In Tasks 1–9, SentryCare consisted strictly of **4 ordinary Linux server VMs** on one flat offline host-only switch (`192.168.56.0/24`) with synthetic data and instant VM snapshots. Once a **cloud-hosted patient portal** and **10 networked infusion-pump stand-ins** (IoMT emulators representing real clinical pumps) are added, five core assumptions from Tasks 1–9 break immediately:

| Assumption From Tasks 1–9 | Old Lab Truth (`192.168.56.0/24`) | Why Adding Cloud Portal + 10 Infusion-Pump Stand-Ins Invalidates It |
| :--- | :--- | :--- |
| **1. Authorization Scope** | Single offline subnet owned/controlled solely by the student under one academic `RoE.md` | Now crosses **three separate owners**: hospital/project owner, **third-party cloud provider** (shared-responsibility boundary), and **biomedical / clinical engineering** + device vendor rules for the pumps. One generic VM RoE is no longer enough. |
| **2. Cloud Provider Pentest Policy** | No external ISP, hypervisor vendor, or multi-tenant Acceptable Use Policy applied | Major clouds (**AWS, Microsoft Azure, GCP**) generally allow customer testing of *your own* permitted staging resources without prior approval, **but strictly prohibit** DoS/DDoS, port/protocol/request flooding, DNS zone walking (e.g., AWS Route 53), testing neighboring tenants, or probing underlying cloud host infrastructure. Violating Acceptable Use Policies can trigger account suspension or legal action. |
| **3. Tool Set** | `nmap -sS`/`-sV`/`-O`/`-sU`, Nessus/OpenVAS "Full and fast", Nikto, ZAP active scan | Standard active network scanners **do not inspect cloud control-plane flaws** (IAM over-privilege, public object storage, security groups, API keys) **and can hang or crash fragile IoMT TCP/IP stacks**. They also cannot understand custom medical-device protocols. |
| **4. Non-Disruption Tolerance** | Moderate — if a Linux lab VM freezes, I revert the snapshot in seconds with zero harm | **Near-zero tolerance on infusion pumps.** Even on stand-in emulators modeling real hospital pumps, any probe that freezes a pump, triggers a watchdog reboot, or drops telemetry represents a **potential patient-safety hazard** in real life. Cloud multi-tenant services also disallow stress/flood tests. |
| **5. Reporting Cadence** | Batch 1-week timeline (final report + fixes consolidated on Days 6–7) | Too slow for internet-facing cloud or safety-critical IoMT assets. A publicly exposed cloud bucket/admin route or an active pump vulnerability requires **same-day critical escalation** (and on real Indian infrastructure, **CERT-In reporting within 6 hours** of detection). |

---

## 2. Assessment of Running the Unchanged Task 9 Pipeline on the New Assets

Running the Task 9 workflow (`vuln_pipeline.sh` + Task 4/5/6/7 active scans + 7-day batch table) **unchanged** against the cloud portal and 10 infusion-pump stand-ins produces a sharp split between what still works and what breaks or turns risky:

| Component From Tasks 1–9 | Verdict | What Still Works vs. What Fails or Risks Disruption |
| :--- | :---: | :--- |
| **`RoE.md` stop conditions, no-DoS, IT Act & CERT-In framing** | **Partially Works** | The core legal principles and stop-on-surprise discipline remain valid, **but** must be updated with cloud AUP clauses, explicit asset IDs/staging URLs, and biomedical safety exclusions. |
| **Manual checklist (`checklist.md`) & Dual-Account Proxy Review (T1 / T7)** | **Works on Cloud Portal** | Still effective for `A01` IDOR, session cookies, TLS, headers, and business logic (`F-10`, `F-15`) **on the cloud staging portal**—provided rate limits stay low and credentials are synthetic. |
| **Passive / Semi-Passive Recon (T2 / T3)** | **Works (With Care)** | Checking owned DNS records, public headers, TLS certificates, and offline metadata remains safe and non-disruptive for both assets. |
| **`vuln_pipeline.sh` Script** | **Fails Immediately** | Hard-coded regex guardrail (`^192\.168\.56\.(10\|20\|30\|40)$`) **blocks** cloud portal hostnames and any new IoMT VLAN IPs. It also lacks cloud-config checks and pump-safe pacing. |
| **Nmap `-sS`/`-sU`/`-O` & Aggressive NSE (T4 / T5 / T8)** | **Risks Disruption on Pumps** | On real or accurately emulated infusion pumps with lightweight embedded stacks, rapid SYN bursts, OS fingerprint malformed packets (`-O`), and UDP probes can **crash network daemons, lock up UI screens, or cause unexpected reboots** (`BASELINE ESTIMATE`: `1` to `2` of `10` pump stand-ins may stall or reset under unmodified `-T4`/`-O` scans). |
| **Nessus Essentials / OpenVAS "Full and fast" (T6)** | **High Risk on Pumps / Incomplete on Cloud** | Unauthenticated heavy plugins risk crashing IoMT devices; Nessus Essentials' `16-IP` cap fits 4 VMs + 10 pumps + 1 cloud portal (`15` IPs total — almost maxed out!), leaving zero headroom for extra replicas. Neither unauthenticated network scan detects cloud IAM or storage-bucket misconfigurations. |
| **7-Day Batch Scoring & Reporting Cadence (T9)** | **Too Slow** | Waiting until Day 6–7 to report an internet-exposed cloud patient portal leak or critical pump issue is unacceptable. Also misses a **Patient Safety Impact** factor in the generic IT CVSS-only score. |

---

## 3. Adaptation Strategy Comparison and Decision

| Criterion | Strategy A: Retain + Extend Scope (Unchanged Tools) | Strategy B: Modify Tooling, Scope Splits & Cadence | Strategy C: Full Programme Redesign (Enterprise Continuous) |
| :--- | :--- | :--- | :--- |
| **Coverage (Cloud + 10 Pump Stand-Ins)** | **Poor on new assets.** Misses cloud IAM/storage/API config and proprietary pump protocols; relies only on old server scans. | **Good and balanced.** Adds read-only cloud CSPM/config review + low-rate app checks on the portal + passive/isolated-emulator audit on pumps. | **Highest.** Continuous CSPM, CI/CD SAST/DAST, dedicated IoMT asset discovery, vendor SBOM tracking, firmware review, and 24/7 SOC. |
| **Legal & Authorization Correctness** | **Weak.** Ignores cloud AUP addenda, biomedical engineering sign-off, and immediate incident escalation rules. | **Strong.** Updates `RoE.md` with two tracks (Cloud Staging vs. Isolated Pump Lab), explicit cloud AUP limits, and same-day critical escalation. | **Strongest.** Formal executive governance, vendor pentest agreements, regulatory healthcare lifecycle compliance, and standing legal sign-offs. |
| **Medical-Device Disruption Risk** | **High / Unacceptable.** Running `-O`, `-T4`, and heavy Nessus/OpenVAS plugins against 10 pump stand-ins risks freezes and reboots. | **Low / Controlled.** Zero active fuzzing on live-mode pumps; uses passive `tcpdump`/Wireshark + asset/config inventory + single-unit offline emulator testing. | **Very Low.** Hardware test benches, clinical-safety review boards, micro-segmented IoMT VLANs, and strict vendor-approved maintenance windows. |
| **1-Week (7-Day) Feasibility** | High (fast to run, but unsafe and wrong). | **High / Realistic.** Reuses Tasks 1–9 skills while adjusting scripts, checklists, and escalation timing inside 7 days. | **Not Feasible in 1 Week.** Requires months of staffing, budget, vendor contracts, SOC tools, and clinical governance setup. |

### Justified Decision: **`MODIFY` (Strategy B)**

- **Chosen decision:** **`MODIFY` (Strategy B)**.
- **Why not `RETAIN` (Strategy A)?** Keeping the exact Task 9 pipeline unchanged violates safe medical-device practice, breaches cloud-testing assumptions (missing cloud control-plane issues while risking flooding limits), and leaves the `15/16` Nessus Essentials IP limit saturated with no safety buffer.
- **Why not `REDESIGN` (Strategy C) right now?** A full hospital-wide continuous AppSec + CSPM + Biomedical IoMT programme is the **right long-term target** for a real multi-specialty hospital, **but** it is completely unrealistic for a one-person student team inside a 7-day academic window.
- **Exact modifications made under Strategy B (`BASELINE ESTIMATE - REPLACE AFTER LAB RUN`):**
  1. **Split `RoE.md` into two tracks:**
     - *Track 1 — Cloud-Hosted Patient Portal (Staging Only):* Obeys AWS/Azure/GCP pentest rules (no DoS/flooding, no zone walking, no multi-tenant probes); allows polite HTTPS header/TLS checks, rate-limited Nuclei (`-rl 10`), ZAP passive/guided crawl, and dual-account manual logic testing.
     - *Track 2 — 10 Infusion-Pump Stand-Ins (Isolated IoMT VLAN):* **Passive-first** (`tcpdump`/Wireshark, switch/VLAN ACL review, firmware-version & default-credential paper audit, `CIS-01`–`CIS-10` adapted). Any active probe is permitted **only on 1 detached bench emulator**, never across all 10 pumps simultaneously.
  2. **Add cloud-config & API checklist items** (IAM least privilege, public bucket/blob check, encryption-at-rest/KMS, cloud audit logs synced to IST/180-day CERT-In retention, API auth/rate limits).
  3. **Adjust Risk Matrix & Reporting Cadence:** Raise **Patient Safety** to an automatic top-tier Impact `5` override in Hospital L × I scoring, and switch critical findings from Day 6 batch reporting to **immediate same-day escalation** (matching CERT-In's 6-hour window on real incidents).
  4. **Update `vuln_pipeline.sh` safely** only after adding explicit staging-only domain/subnet validation, `-T2` max rate, and a hard **no-scan blocklist** for the 10 pump IP addresses.

*Sample modified-schedule note (`BASELINE ESTIMATE - REPLACE AFTER LAB RUN`):* Reallocating the 7-day plan gives ~`2.0` days to Cloud Staging checks, ~`1.5` days to passive IoMT inventory/1-unit bench check, ~`1.5` days to triage/scoring (with patient-safety weight), and ~`2.0` days for RoE update, verification, and final report/cleanup (`34–36` total hours).

---

## 4. Baseline Justification and Explicit Residual Failure Condition

### 4.1 Why Strategy B Is a Defensible Baseline

Strategy B keeps everything that already worked reliably in Tasks 1–9 (manual checklists, protocol-aware checks on standard servers, synthetic dual-account logic review, L × I + EPSS scoring, and `RoE.md` stop triggers) while removing the exact dangers introduced by cloud hosting and infusion pumps. It delivers meaningful risk reduction within 7 days without risking device freezes or violating cloud Acceptable Use Policies.

### 4.2 Explicit Residual Failure Condition (Stated Blind Spot)

**Residual failure condition:** Suppose one or more of the 10 infusion-pump stand-ins communicate with a central nurse-station server using an **undocumented proprietary binary protocol** over a custom TCP or UDP port (potentially wrapped in pinned TLS or custom encoding), with no public vendor specification or firmware image available.

- **Why Strategy B still fails here:**
  - Passive `tcpdump` / Wireshark sees packets, IPs, ports, and timing, **but cannot decode** authentication tokens, command payloads, replay flaws, or dosing-parameter tampering inside the proprietary binary stream.
  - Nmap/NSE, Nessus/OpenVAS, Nuclei, and standard web proxies (`Burp`/`ZAP`) have **zero parsers or CVE signatures** for an undocumented vendor protocol.
  - Aggressive blind fuzzing to probe that port is **forbidden** because malformed packets can hang or reboot the pump.
- **Required honest disclosure & mitigation:** Never report "0 findings on proprietary port = pump is secure." Flag the port explicitly as **Unassessed / Residual High-Risk Blind Spot**, isolate all 10 pumps on a strict VLAN with allow-listed firewall rules (`only pump ↔ nurse-station server`), require signed vendor security test reports/SBOM, and schedule separate vendor-authorized hardware/firmware testing outside the 1-week baseline assessment.

---

## 5. Evaluation of an AI-Assisted Vulnerability-Triage Tool

Some teams try feeding scanner CSV/JSON outputs or banner logs into an AI-assisted triage tool to speed up Task 9 deduplication and prioritization. That can save reading time, **but carries real technical, safety, and compliance risks**—especially in a hospital assessment.

### 5.1 Key Risks

1. **Hallucinated Findings & Fake CVEs:** LLMs frequently invent plausible-sounding CVE IDs, mix up CVSS v2 vs. v3.1 base scores, claim fixed distro backports (like Ubuntu-patched `OpenSSH 7.6p1`) are still exploitable, or exaggerate benign HTTP banners into Critical RCEs.
2. **Over-Reliance Risk (Missed Real Flaws):** A tired student or solo analyst may blindly accept an AI's *"Likely False Positive — Safe to Ignore"* tag, accidentally dismissing a real custom IDOR (`F-10`), cloud IAM flaw, or pump misconfiguration. Pasting raw scan outputs containing real credentials, cloud keys, or patient data into an **external cloud AI API** also violates the `RoE.md` no-exfiltration rule and Indian privacy obligations.
3. **Auditor Explainability:** Academic evaluators, hospital boards, and CERT-In/regulatory auditors do **not** accept *"the AI ranked it #3."* Every finding must trace back to **reproducible command output, an exact NVD/CVE link, a written L × I rationale, and verified packet/screenshot evidence**.
4. **Inconsistent Scoring:** Changing prompt wording slightly can flip an AI's ranking of the same finding between High and Medium, breaking the repeatability that Tasks 1, 6, and 9 require.

### 5.2 Human-Verification Trust Boundaries

| Activity | Allowed for AI Helper? | Required Human Verification / Hard Rule |
| :--- | :---: | :--- |
| Grouping duplicate wording from sanitized scanner CSV text | **Yes (local / redacted only)** | Human checks merged rows to confirm no distinct host/port finding was dropped. |
| Polishing plain English summary prose or checklist wording | **Yes (no raw secrets)** | Human confirms technical meaning, numbers, and scope labels match real output. |
| Assigning or confirming CVE IDs, affected versions & CVSS scores | **No — untrusted draft only** | Human verifies every CVE, affected version range, and CVSS vector directly against **NVD** and VM package version (`dpkg -l` / `-sV`). |
| Marking a finding as False Positive or Closing a Finding | **No** | Human must reproduce or disprove every finding directly inside the isolated VM/proxy/pcap before dropping it. |
| Final Hospital L × I Ranking & Patient-Safety Decisions | **No** | Human owns final sign-off and justifies any disagreement (like `F-12` dropping or `F-10` / `F-09` rising). |
| Receiving raw PHI, credentials, cloud tokens, or full packet captures | **Strictly Forbidden** | Never upload sensitive lab/hospital records to external AI APIs (`RoE.md` data-exfiltration ban). |

**Bottom line:** Treat an AI triage assistant strictly like a **fast, unreliable intern writing rough notes**—helpful for formatting and grouping redacted text, **never** allowed to verify facts, dismiss risks, touch sensitive data, or sign off on final hospital prioritization.

---

## 6. Task 10 Post-Lab Replacement Steps

1. Set up a separate cloud staging target (with written/account-owned scope matching provider AUP) and record safe passive/app check counts—or note clearly if evaluated as a design scenario only.
2. Stand up an isolated emulator subnet representing the 10 infusion-pump stand-ins (e.g., lightweight simulated TCP/telemetry scripts on a separate virtual VLAN) and record passive `tcpdump` observations vs. single-unit bench test notes.
3. Update `RoE.md` and `vuln_pipeline.sh` with the Track 1 / Track 2 split and hard pump-IP blocklist before running any active check.
4. Replace every `BASELINE ESTIMATE - REPLACE AFTER LAB RUN` marker with actual emulator timings, cloud checklist counts, and NVD-verified triage notes.
