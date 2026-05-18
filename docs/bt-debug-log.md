# Bluetooth SPP Failure Analysis — ELM327 v2.1 on Jancar Android 13

## Symptom
Car Scanner and Torque Lite on the stereo can pair the ELM327 v2.1 dongle
but cannot establish an SPP connection. The same dongle works fine from a Samsung S21 FE.

## Devices involved

| Device | Address | Role |
|--------|---------|------|
| Stereo | `18:9E:AD:81:06:04` | BT initiator |
| ELM327 v2.1 clone | `00:10:CC:4F:36:03` | OBD2 SPP server (PIN 1234) |
| Galaxy S21 FE | `BC:F7:30:E7:95:7B` | Reference device (works fine) |

## Diagnostic steps taken

1. **Pairing** — succeeds. Dongle appears in Jancar BT settings.
2. **Manual connect from Car Scanner** — UI hangs ~5s, then "Could not connect to adapter".
3. **`logcat | grep -i rfcomm`** — shows the channel is opened by `com.jancar.btservice` before Car Scanner can claim it.
4. **`dumpsys bluetooth_manager`** — confirms one active SPP connection owned by `com.jancar.btservice`.
5. **Trying to stop the service** — `adb shell svc bluetooth disable` requires `BLUETOOTH_ADMIN`, not granted via ADB.

## Root cause

The Jancar firmware stores the OBD2 dongle MAC address in `/blink_config` on the
`jansys` partition and auto-connects via SPP on every boot. This hijacks the RFCOMM
channel before any user app can claim it.

## Workarounds

| Approach | Status |
|----------|--------|
| Use Car Scanner from S21 phone instead | ✅ Works |
| `pm disable-user com.jancar.btservice` before connecting | 🟡 Breaks BT music too |
| Pair OBD2 to a different MAC | 🟡 Jancar grabs any paired SPP device |
| Magisk root → edit `/blink_config` → reboot | ❌ Planned (Phase 2) |
| WiFi OBD2 adapter instead of BT | ❌ On roadmap |

## Lesson

Aftermarket Chinese stereos are not just "Android with a custom launcher" — the OEM
firmware runs its own services that compete directly with user apps for hardware resources.
Root access is required to fully control the device.
