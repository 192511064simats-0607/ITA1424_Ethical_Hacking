#!/usr/bin/env bash
# vuln_pipeline.sh — Defensive Vulnerability-Identification Wrapper Script
# Course: ITA1424 Ethical Hacking — Assignment 1 (CO1), SIMATS Engineering
# Author: Purushothaman V (Reg No: 192511064)
# Target Scope: SentryCare Hospital Isolated Lab Replica (192.168.56.0/24 ONLY)
# Compliance: RoE.md (no DoS, no brute-force, no exploitation, no exfiltration)
#
# Usage (inside kali-auditor-192511064):
#   chmod +x vuln_pipeline.sh
#   ./vuln_pipeline.sh 192.168.56.10

set -u

TARGET="${1:-}"
OUT_BASE="./results"
TIMESTAMP="$(date '+%Y%m%d_%H%M%S')"
PORTS="21,22,80,443,445,3306,8080"

if [[ -z "$TARGET" ]]; then
  echo "Usage: $0 TARGET_IP (example: 192.168.56.10)" >&2
  exit 1
fi

# Hard scope guardrail: allow only isolated host-only lab targets (.10 to .40)
if [[ ! "$TARGET" =~ ^192\.168\.56\.(10|20|30|40)$ ]]; then
  echo "ERROR: Refusing target '$TARGET'. Only isolated SentryCare replica IPs" >&2
  echo "       (192.168.56.10, .20, .30, .40) are authorized under RoE.md." >&2
  exit 2
fi

for cmd in nmap curl; do
  if ! command -v "$cmd" >/dev/null 2>&1; then
    echo "ERROR: Required tool '$cmd' is not installed in this VM." >&2
    exit 3
  fi
done

RUN_DIR="${OUT_BASE}/${TARGET}_${TIMESTAMP}"
mkdir -p "$RUN_DIR"

echo "Starting defensive scan pipeline for ${TARGET} at $(date '+%Y-%m-%d %H:%M:%S %Z')"
echo "Outputs will be saved to: ${RUN_DIR}"

# Stage 1: Gentle service/version scan (polite timing -T2, scoped ports only)
echo "[1/4] Running polite nmap service/version discovery..."
nmap -sV -T2 -Pn -p "$PORTS" "$TARGET" -oN "${RUN_DIR}/01_nmap_services.txt"

# Stage 2: Safe read-only NSE metadata scripts (no exploit, dos, or brute categories)
echo "[2/4] Running safe read-only NSE checks..."
nmap -T2 -Pn -p "$PORTS" \
  --script "ftp-anon,smb2-security-mode,ssl-enum-ciphers,http-security-headers" \
  "$TARGET" -oN "${RUN_DIR}/02_nmap_safe_nse.txt"

# Stage 3: Passive HTTP header capture on HTTPS (443) and Tomcat/alt HTTP (8080)
echo "[3/4] Capturing HTTP response headers (no body download)..."
{
  echo "=== HEAD https://${TARGET}:443 ==="
  curl -skI --max-time 5 "https://${TARGET}/" 2>&1 || echo "Port 443 not reachable or skipped."
  echo ""
  echo "=== HEAD http://${TARGET}:8080 ==="
  curl -sI --max-time 5 "http://${TARGET}:8080/" 2>&1 || echo "Port 8080 not reachable or skipped."
} > "${RUN_DIR}/03_http_headers.txt"

# Stage 4: Plain-text run summary for manual triage and ground-truth comparison
echo "[4/4] Writing plain-text summary..."
OPEN_COUNT="$(grep -c '^[0-9]*/tcp[[:space:]]*open' "${RUN_DIR}/01_nmap_services.txt" || true)"
{
  echo "SentryCare Lab Replica — Defensive Scan Summary"
  echo "RoE Ref: ROE-ITA1424-A1-192511064"
  echo "Candidate: Purushothaman V (192511064)"
  echo "Target IP: ${TARGET}"
  echo "Run Timestamp: $(date '+%Y-%m-%d %H:%M:%S %Z')"
  echo "Open TCP Ports Found (scoped list): ${OPEN_COUNT}"
  echo "Files:"
  echo "  - ${RUN_DIR}/01_nmap_services.txt"
  echo "  - ${RUN_DIR}/02_nmap_safe_nse.txt"
  echo "  - ${RUN_DIR}/03_http_headers.txt"
  echo "Reminder: Manually triage every warning to separate true positives from false positives."
} > "${RUN_DIR}/summary.txt"

cat "${RUN_DIR}/summary.txt"
echo "Done. Review saved outputs locally; do not upload raw captures outside the lab."
