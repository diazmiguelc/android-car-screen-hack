# 🚗 Android Car Screen Hack — RK3326 Aftermarket Stereo

> Debloating, optimization and custom app stack for a Chinese Android 13 car stereo

![Android](https://img.shields.io/badge/Android-13-3DDC84?style=flat&logo=android&logoColor=white)
![Rockchip](https://img.shields.io/badge/SoC-RK3326-FF6600?style=flat)
![ADB](https://img.shields.io/badge/ADB-Wireless-4285F4?style=flat)
![Linux](https://img.shields.io/badge/Pop!_OS-Cosmic-48B9C7?style=flat&logo=popos&logoColor=white)
![Status](https://img.shields.io/badge/Status-Phase%201%20Complete-yellow)
![License](https://img.shields.io/badge/License-MIT-blue)

---

## The Problem

Aftermarket Android car stereos from Chinese manufacturers ship with:

- **Google bloatware** consuming RAM constantly on 4 GB hardware
- **Proprietary Jancar launcher** that depends on Google Services and frequently freezes
- **Pre-installed Chinese apps** with no value (TradingView, Adobe Reader, factory test menus)
- **No offline GPS**, no ad-free media player, no usable OBD2 workflow
- **Bluetooth stack hijacking** — the Jancar BT service occupies the SPP RFCOMM channel, blocking OBD2 apps

**Goal:** transform a sluggish ~€150 Chinese car stereo into a fast, Google-free, privacy-respecting head unit.

---

## Hardware

| Component | Value |
|-----------|-------|
| SoC | Rockchip RK3326 (ARMv8 / arm64-v8a) |
| Android | 13 |
| RAM / Storage | 4 GB / 64 GB |
| Bluetooth | 5.0 (Jancar stack) |
| GPS | Standalone GPS / AGPS / GLONASS |
| Display | 1280×720 |
| Car | Toyota Aygo 2007 |

---

## Architecture

```mermaid
graph TD
    A[ThinkPad S430 · Pop!_OS Cosmic] -->|ADB over WiFi| B[Android 13 Stereo · RK3326]
    B --> C[Fokus Launcher]
    B --> D[F-Droid Store]
    B --> E[NewPipe · YouTube]
    B --> F[Organic Maps · Offline GPS]
    B --> G[Transistor · Radio]
    B --> H[Car Scanner · OBD2]
    B --> I[Jancar System Services]
    I --> J[BT Audio · Calls]
    I --> K[FM Radio]
    I --> L[Audio DSP]
    M[Samsung S21 FE] -.->|BT Tethering| B
    N[ELM327 OBD2] -.->|RFCOMM SPP| B
```

---

## Tech Stack

- **ADB over WiFi** — wireless debugging, no USB cable required
- **Pop!_OS Cosmic** — Linux workstation for all ADB commands
- **F-Droid** — FOSS app repository
- **Bash** — automation scripts (debloat, install, adb-connect)

---

## What Was Done

### Phase 1 — Reconnaissance
```bash
adb shell getprop ro.product.board    # rk30sdk
adb shell getprop ro.chipname         # rk3326_r
adb shell pm list packages > packages.txt
```

### Phase 2 — Debloating (fully reversible)
9 Google packages and 15 bloatware apps removed with `pm uninstall -k --user 0`.
Full list in `docs/package-list.md`. Restore any package with:
```bash
adb shell pm install-existing <package.name>
```

### Phase 3 — Animation tuning
```bash
adb shell settings put global window_animation_scale 0.0
adb shell settings put global transition_animation_scale 0.0
adb shell settings put global animator_duration_scale 0.5
```

### Phase 4 — Custom app stack
See `scripts/install-apps.sh` for the full sequence.

---

## App Stack (Google-Free)

| Category | App | Source |
|----------|-----|--------|
| Launcher | Fokus Launcher | F-Droid |
| App store | F-Droid | f-droid.org |
| Offline GPS | Organic Maps | F-Droid |
| YouTube | NewPipe | F-Droid |
| Radio | Transistor | F-Droid |
| OBD2 | Car Scanner ELM (arm64) | APKMirror |

---

## Key ADB Commands

```bash
# Connect wirelessly
adb connect <IP>:<PORT>

# Find port after reboot
./scripts/adb-connect.sh 10.69.134.209

# Screenshot
adb shell screencap -p /sdcard/screen.png && adb pull /sdcard/screen.png

# List user-installed packages
adb shell pm list packages -3

# Restore a removed package
adb shell pm install-existing com.package.name
```

---

## What I Learned

- Wireless ADB is fully viable — entire project completed without a USB cable
- `pm uninstall -k --user 0` is 100% reversible — no risk of bricking
- GSF must be kept — Jancar Bluetooth depends on it for SPP audio profile
- Animation scaling gives the biggest perceived speed boost for the smallest change
- Aftermarket Chinese stereos run proprietary services that compete with user apps for hardware

## What Went Wrong

- Removing `com.google.android.gsf` initially broke the Jancar launcher (black screen)
- Wireless ADB port changes on every reboot — solved with `adb-connect.sh`
- ELM327 v2.1 clone won't connect from the stereo — Jancar BT service hijacks the SPP channel (see `docs/bt-debug-log.md`)

---

## Roadmap

- [ ] Magisk root via patched `boot.img` (RK3326 method)
- [ ] Delete Jancar BT auto-connect config (`/blink_config`)
- [ ] Configure BT tethering (S21 → stereo)
- [ ] WiFi OBD2 adapter (better Android 13 compatibility)
- [ ] Aurora Store for anonymous Play Store access

---

## License

MIT — feel free to adapt for your own car stereo project.

---

**Miguel Diaz** · [linkedin.com/in/miguelangel-diaz](https://linkedin.com/in/miguelangel-diaz)  
*Tools: ADB · Pop!_OS · Bash · Linux*
