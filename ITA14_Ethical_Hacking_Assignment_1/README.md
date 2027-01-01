# ITA1424 – Ethical Hacking | Assignment 1 (CO1)

**Title:** Apply, Compare and Justify Reconnaissance, Footprinting and Vulnerability-Scanning Techniques for a Hospital Network Security Assessment  
**Scenario:** SentryCare Multi-Specialty Hospital (Krishnagiri) – Isolated Lab Replica  
**Candidate:** Purushothaman V  
**Register Number:** 192511064  
**Institution:** SIMATS Engineering  
**Total Marks:** 50  

## Repository Structure

| File / Folder | Description |
| --- | --- |
| `README.md` | Assignment overview, scope, and navigation |
| `RoE.md` | Written self-authorization Rules of Engagement (Indian IT Act 2000 & CERT-In basis) |
| `checklist.md` | Task 1 CIS-style manual audit pass/fail checklist |
| `report.md` | Complete Vulnerability Assessment Report covering Tasks 1–10 |
| `vuln_pipeline.sh` | Defensive, scope-locked Bash wrapper script for Task 1 automated discovery |
| `sentrycare-marker-check.yaml` | Minimal custom read-only Nuclei template for Task 6 lab web-app verification |
| `evidence/` | Raw scan outputs, packet captures, graphs, and screenshots organized by task (`task1`–`task10`) |

## Task Coverage (50 Marks)

1. Approaches to Vulnerability Identification (4 Marks)
2. Passive, Semi-Passive and Active Reconnaissance (5 Marks)
3. OSINT and Social-Engineering-Aware Footprinting Tools (4 Marks)
4. Host and Port Discovery with Nmap (5 Marks)
5. Service/Version Enumeration and Banner Grabbing (4 Marks)
6. Automated Vulnerability Scanners (5 Marks)
7. Web-Application Vulnerability Scanning (4 Marks)
8. Network Topology and Attack-Surface Mapping (5 Marks)
9. Integrated Vulnerability Assessment and Prioritization (6 Marks)
10. Re-apply and Adapt the Vulnerability-Identification Methodology (8 Marks)

## Safety & Authorization Notice

All testing documented in this repository is strictly restricted to an isolated, self-built virtual lab subnet under a self-issued Rules of Engagement. No live hospital network, production server, or unauthorized third-party system was scanned or tested.
