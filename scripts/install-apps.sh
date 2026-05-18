#!/usr/bin/env bash
# ─────────────────────────────────────────────────────────────
# install-apps.sh — Install the Google-free app stack
# ─────────────────────────────────────────────────────────────
# Place the APK files in ./apks/ before running.
# Download links are in docs/package-list.md
# ─────────────────────────────────────────────────────────────
set -euo pipefail

APK_DIR="${APK_DIR:-./apks}"

if ! adb get-state >/dev/null 2>&1; then
    echo "[install] ERROR: no device connected."
    exit 1
fi

if [ ! -d "$APK_DIR" ]; then
    echo "[install] ERROR: $APK_DIR not found. Create it and drop APKs there."
    exit 1
fi

install_apk() {
    local apk="$1"
    if [ -f "$APK_DIR/$apk" ]; then
        echo "[install] $apk"
        adb install -r "$APK_DIR/$apk"
    else
        echo "[install] SKIP $apk (file not found in $APK_DIR)"
    fi
}

# Order matters: launcher first
install_apk fokus-launcher.apk
install_apk F-Droid.apk
install_apk newpipe.apk
install_apk organic-maps.apk
install_apk transistor.apk
install_apk car-scanner-arm64.apk
install_apk torque-lite.apk
install_apk geoweather.apk

echo ""
echo "[install] Done. Set Fokus as default launcher:"
echo "  Settings → Apps → Default apps → Home app → Fokus"
