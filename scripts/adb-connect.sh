#!/usr/bin/env bash
# ─────────────────────────────────────────────────────────────
# adb-connect.sh — Find the wireless ADB port after a reboot
# ─────────────────────────────────────────────────────────────
# The Jancar stereo opens a random port in 35000-50000 on every
# reboot when "Wireless debugging" is enabled. This script scans
# the range and connects to the first one that answers.
# ─────────────────────────────────────────────────────────────
set -euo pipefail

IP="${1:-10.69.134.209}"
RANGE_START="${2:-35000}"
RANGE_END="${3:-50000}"

echo "[adb-connect] Scanning $IP ports $RANGE_START-$RANGE_END..."

for port in $(seq "$RANGE_START" "$RANGE_END"); do
    result=$(adb connect "$IP:$port" 2>&1 || true)
    if [[ "$result" == *"connected"* ]]; then
        echo "[adb-connect] ✓ Connected on port $port"
        adb devices
        exit 0
    fi
done

echo "[adb-connect] ✗ No open ADB port found in range."
echo "  Make sure 'Wireless debugging' is ON in the stereo's developer options."
exit 1
