# Task 1 — CIS-Style Manual Security Audit Checklist

## Assessment Metadata

| Field | Detail |
| :--- | :--- |
| Document ID | `CHK-ITA1424-A1-192511064` |
| Companion RoE | `RoE.md` (`ROE-ITA1424-A1-192511064`) |
| Course | ITA1424 — Ethical Hacking |
| Assignment | Assignment 1 (CO1) — Task 1 Manual Baseline Audit |
| Institution | SIMATS Engineering |
| Candidate | Purushothaman V (Reg No: 192511064) |
| Target Environment | SentryCare Multi-Specialty Hospital (Krishnagiri) — Isolated Lab Replica (`192.168.56.0/24`) |
| Audit Window | 30 December 2026 – 06 January 2027 (IST) |
| Benchmark Alignment | CIS Controls v8 / CIS Linux & Web Application Hardening Style, CERT-In 2022 Directions |

---

## Audit Summary Scorecard

| Metric | Value |
| :--- | :--- |
| Total Manual Audit Controls | 10 |
| Controls Passed | 0 |
| Controls Failed | 0 |
| Controls Pending Verification | 10 |
| Baseline Compliance Rate | Pending Execution |

---

## 10-Item CIS-Style Manual Audit Pass/Fail Table

| Item ID | CIS Control Ref | Control Domain | Manual Audit Criterion (Pass Condition) | Verification Method (Isolated Lab) | Severity | Status (Pass / Fail) | Evidence & Remediation Notes |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `CIS-01` | CIS v8 5.4 / 6.8 | Access Control & Least Privilege | No shared or default vendor accounts remain active; administrative privileges are restricted to named role-based accounts with least privilege enforced on OS, EHR, and DB services. | Review `/etc/passwd`, `sudoers`, EHR admin roles, and database user grants on `192.168.56.10`–`.30`. | Critical | Pending Verification | Record active privileged account list (redacted); disable or rename default accounts if found. |
| `CIS-02` | CIS v8 5.2 / 6.3 / 6.5 | Authentication & MFA Policy | Minimum 12-character complex passwords, account lockout after failed attempts, and MFA enabled for all administrative and EHR portal logins (synthetic lab accounts). | Inspect `/etc/login.defs`, PAM lockout settings, and EHR authentication policy configuration on `192.168.56.20`. | Critical | Pending Verification | Capture redacted policy settings; enforce lockout and strong password length on failure. |
| `CIS-03` | CIS v8 4.4 / 4.8 / 9.2 | Network Isolation & Firewall Baseline | Lab VMs use host-only networking (`192.168.56.0/24`) with no bridged/NAT egress; host firewall defaults to deny inbound and exposes only approved ports (`443`, `22` admin-only). | Verify hypervisor NIC mode, check `ufw status` / `nft list ruleset`, and perform low-rate `nmap` scan from `192.168.56.100`. | Critical | Pending Verification | Log active listening sockets and firewall rules; immediately stop testing if external routing exists. |
| `CIS-04` | CIS v8 7.1 / 7.3 | Patch Management & Supported Versions | OS kernel, web server, EHR runtime, and database engine run supported versions with critical and high security updates applied and no end-of-life components exposed. | Check OS release, installed package update status (`apt list --upgradable` / vendor versions), and service banners locally. | High | Pending Verification | Record version identifiers and missing security updates; schedule offline/controlled lab patching. |
| `CIS-05` | CIS v8 3.10 | Encryption in Transit (TLS & SSH Hardening) | Portal and EHR traffic enforce HTTPS with TLS 1.2 or TLS 1.3 only (SSLv3/TLS 1.0/1.1 and weak ciphers disabled); SSH uses key-based auth with root login disabled. | Review web server TLS config, run safe local TLS check, and inspect `/etc/ssh/sshd_config` (`PermitRootLogin no`, `PasswordAuthentication no`). | High | Pending Verification | Save redacted cipher list and SSH directive output; remediate deprecated protocols or password SSH. |
| `CIS-06` | CIS v8 3.11 | Data-at-Rest Protection & Secret Hygiene | Synthetic EHR database files and backups use encryption at rest or protected storage; no hardcoded plaintext credentials, API keys, or secrets exist in configs or web roots. | Inspect DB storage configuration, directory permissions, and configuration files on `192.168.56.10`–`.30` without bulk exporting records. | High | Pending Verification | Note config file paths only (never paste plaintext secrets); move secrets to restricted environment configs. |
| `CIS-07` | CIS v8 8.2 / 8.4 / 8.5 / 8.10 | Audit Logging, NTP Sync & CERT-In 180-Day Retention | OS, authentication, web, and database audit logs are enabled, protected from tampering, synchronized to NIC/NPL NTP reference (IST / UTC+05:30), and configured for rolling 180-day retention. | Inspect `timedatectl`, `chrony`/NTP config, `rsyslog`/`auditd` status, and log rotation retention settings on `192.168.56.40` and targets. | High | Pending Verification | Capture redacted `timedatectl` and logrotate policy excerpts verifying 180-day retention alignment with CERT-In 2022 directions. |
| `CIS-08` | CIS v8 16.1 / 16.11 | Web Application & Session Hardening | Session cookies set `HttpOnly`, `Secure`, and `SameSite`; idle session timeout is enforced; directory listing is disabled; headers (`HSTS`, `X-Content-Type-Options`, `X-Frame-Options`, `CSP`) are present. | Inspect HTTP response headers (`curl -I` strictly against `https://192.168.56.10`) and web server virtual host configs. | Medium | Pending Verification | Record sanitized response header output; add missing headers and harden session cookies on failure. |
| `CIS-09` | CIS v8 4.1 / 4.8 / 10.1 | Host Hardening, File Permissions & Malware Defense | Unnecessary services/daemons are disabled; critical system files (`/etc/passwd`, `/etc/shadow`, DB configs) enforce strict permissions; no unexpected world-writable files exist in app paths; endpoint protection or file integrity monitoring is active. | Review enabled systemd units (`systemctl list-unit-files`), check file permissions (`ls -l`), and verify integrity/AV tooling status. | Medium | Pending Verification | Document unneeded running services or loose permissions; disable surplus daemons and restrict file modes. |
| `CIS-10` | CIS v8 11.1 / 11.2 / 11.5 / 17.1 | Snapshot Recovery & Incident Readiness | Clean pre-test VM snapshots exist and are verified recoverable; encrypted offline backup procedure is documented; RoE emergency stop criteria and 6-hour CERT-In escalation pathway are accessible. | Confirm hypervisor snapshot list prior to testing, verify backup metadata, and cross-check escalation contacts in `RoE.md` Section 6. | Medium | Pending Verification | Record snapshot creation timestamp (IST) and verify rollback readiness before Phase 3 verification begins. |

---

## Pass / Fail Scoring Rules

- **PASS:** All stated manual verification criteria are satisfied completely and supported by sanitized evidence captured within the isolated `192.168.56.0/24` lab replica.
- **FAIL:** One or more stated criteria are not met, partially implemented, or unsupported by evidence; document the risk, affected lab asset IP, and recommended remediation.
- **Pending Verification:** Initial baseline state prior to executing the manual check inside the isolated VM; update every row to **PASS** or **FAIL** during Phase 2 (31 December 2026 – 01 January 2027) and recalculate the summary scorecard above.
- **Compliance Percentage Formula:** `(Controls Passed / 10) × 100`.
- **Evidence Handling Rule:** Store only redacted excerpts and minimal screenshots inside the local encrypted workspace; never export bulk synthetic database records or plaintext credentials.
