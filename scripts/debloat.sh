#!/usr/bin/env bash
# ─────────────────────────────────────────────────────────────
# debloat.sh — Reversible debloating for RK3326 Jancar Android 13
# ─────────────────────────────────────────────────────────────
# All uninstalls use `pm uninstall -k --user 0` which preserves
# the APK on /system. Restore any package with:
# adb shell pm install-existing <package.name>
# ─────────────────────────────────────────────────────────────
set -euo pipefail

echo "[debloat] Checking ADB connection..."
if ! adb get-state >/dev/null 2>&1; then
    echo "[debloat] ERROR: no device connected. Run scripts/adb-connect.sh first."
    exit 1
fi

uninstall() {
    local pkg="$1"
    echo "[debloat] Removing $pkg"
    adb shell pm uninstall -k --user 0 "$pkg" || echo "  (not present, skipping)"
}

# ─── Google stack ───
GOOGLE_PACKAGES=(
    com.google.android.gms
    com.google.android.youtube
    com.google.android.googlequicksearchbox
    com.google.android.apps.maps
    com.google.android.apps.docs
    com.google.android.tts
    com.google.android.partnersetup
    com.google.android.feedback
    com.android.chrome
)

# ─── Chinese / generic bloatware ───
BLOATWARE_PACKAGES=(
    com.tradingview.tradingviewapp
    com.adobe.reader
    com.autochips.backcarapp
    com.autochips.factorytest
    com.autochips.update
    com.example.androidnewmenuapp
    com.android.cnsetting
    com.android.email
    com.android.calendar
    com.android.contacts
    com.android.deskclock
    com.android.gallery3d
    com.android.printspooler
    com.android.providers.partnerbookmarks
    com.android.wallpaperpicker
)

echo ""
echo "──── Removing Google packages ────"
for pkg in "${GOOGLE_PACKAGES[@]}"; do uninstall "$pkg"; done

echo ""
echo "──── Removing bloatware ────"
for pkg in "${BLOATWARE_PACKAGES[@]}"; do uninstall "$pkg"; done

echo ""
echo "──── Tuning animations ────"
adb shell settings put global window_animation_scale 0.0
adb shell settings put global transition_animation_scale 0.0
adb shell settings put global animator_duration_scale 0.5

echo ""
echo "[debloat] Done. Reboot the head unit to apply all changes:"
echo "  adb reboot"
