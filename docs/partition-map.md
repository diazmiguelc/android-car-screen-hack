# Partition Map — RK3326 Jancar Android 13

Output of `adb shell ls -la /dev/block/by-name/` mapped to a human-readable table.

| Partition | Block device | Purpose | Notes |
|-----------|--------------|---------|-------|
| `uboot` | mmcblk2p2 | U-Boot bootloader | Do not touch |
| `trust` | mmcblk2p3 | Trusted firmware (TEE) | Do not touch |
| `boot` | mmcblk2p7 | Kernel + ramdisk | Target for Magisk patching |
| `recovery` | mmcblk2p8 | Recovery image | Accessible, useful for backup |
| `super` | mmcblk2p19 | Dynamic system (A/B slots) | Houses system, vendor, product |
| `userdata` | mmcblk2p20 | User data | ~51 GB free |
| `jancar` | mmcblk2p14 | Jancar proprietary apps | Source of bloat |
| `january` | mmcblk2p15 | Jancar user data | BT pairing cache, etc. |
| `jansys` | mmcblk2p16 | Jancar system configs | Contains `/blink_config` (OBD2 MAC) |

## Notes on the Jancar partitions

The three `jancar*` partitions are the manufacturer's customization layer. They store:

- Proprietary launcher and settings APKs
- Auto-pair Bluetooth configuration (`/blink_config`)
- DSP audio profile for the TM2313 chip
- Radio (FM) tuner configuration

Modifying anything here requires root. The OBD2 auto-pair bug originates in `/blink_config`.
