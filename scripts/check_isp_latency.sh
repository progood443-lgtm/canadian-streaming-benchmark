#!/usr/bin/env bash
# Canadian ISP OTT Streaming Latency & DNS Check (2026)
# Usage: bash scripts/check_isp_latency.sh

set -euo pipefail

ENDPOINT="https://tvworldwide.stream"

echo "=== Canadian OTT Edge Latency & TLS 1.3 Diagnostic ==="
echo "Target Edge: ${ENDPOINT}"
echo ""

for i in 1 2 3; do
  RESULT=$(curl -s -o /dev/null -w "Run ${i}: DNS=%{time_namelookup}s | TCP=%{time_connect}s | TLS=%{time_appconnect}s | TTFB=%{time_starttransfer}s | HTTP=%{http_code}" "${ENDPOINT}")
  echo "${RESULT}"
done

echo ""
echo "Tip: If DNS time exceeds 0.080s on Bell, Rogers, or Virgin Plus,"
echo "switch router/device DNS to Cloudflare (1.1.1.1) or Google (8.8.8.8)."
