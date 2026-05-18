# Package List — RK3326 Jancar Android 13 (176 packages total)

Categorized output of `adb shell pm list packages`.

## ✅ Removed — Google stack (9)

| Package | What it does |
|---------|--------------|
| `com.google.android.gms` | Google Play Services |
| `com.google.android.youtube` | YouTube |
| `com.google.android.googlequicksearchbox` | Google Search / Assistant |
| `com.google.android.apps.maps` | Google Maps |
| `com.google.android.apps.docs` | Google Docs |
| `com.google.android.tts` | Google TTS |
| `com.google.android.partnersetup` | OEM partner setup |
| `com.google.android.feedback` | Feedback agent |
| `com.android.chrome` | Chrome browser |

## ⚠️ Kept — Google package required by Jancar

| Package | Why kept |
|---------|----------|
| `com.google.android.gsf` | Jancar BT stack depends on it for SPP audio profile. Removing breaks BT audio and calls. |

## ✅ Removed — Bloatware (15)

| Package | What it was |
|---------|-------------|
| `com.tradingview.tradingviewapp` | Crypto chart app pre-installed |
| `com.adobe.reader` | PDF reader |
| `com.autochips.backcarapp` | Reverse camera helper (no camera in this car) |
| `com.autochips.factorytest` | Factory test menu |
| `com.autochips.update` | OEM OTA updater |
| `com.example.androidnewmenuapp` | Demo menu app |
| `com.android.cnsetting` | Chinese-region settings |
| `com.android.email` | AOSP email |
| `com.android.calendar` | AOSP calendar |
| `com.android.contacts` | AOSP contacts |
| `com.android.deskclock` | Clock app |
| `com.android.gallery3d` | AOSP gallery |
| `com.android.printspooler` | Print spooler |
| `com.android.providers.partnerbookmarks` | OEM bookmarks |
| `com.android.wallpaperpicker` | Wallpaper picker |

## 🔒 Kept — Jancar system services (do NOT remove)

| Package | Purpose |
|---------|---------|
| `com.jancar.services` | Base system services |
| `com.jancar.settings` | Settings app |
| `com.jancar.bluetooth` | BT music + hands-free calls |
| `com.jancar.btservice` | BT base service (holds OBD2 SPP channel) |
| `com.jancar.tftdisplay` | Display driver |
| `com.jancar.floatmenu` | Left-side floating menu |
| `com.jancar.audiosettings` | Audio DSP routing |
| `com.jancar.radio` | FM radio |
| `com.jancar.recents` | Recents UI |
| `com.jancar.launcher` | Original launcher — replaced by Fokus but kept as fallback |

## ✅ Installed — Custom app stack

| Package | App |
|---------|-----|
| `de.cyb3rko.fokus` | Fokus Launcher |
| `org.fdroid.fdroid` | F-Droid |
| `org.schabi.newpipe` | NewPipe |
| `app.organicmaps` | Organic Maps |
| `org.y20k.transistor` | Transistor |
| `com.ovz.carscannerelm327` | Car Scanner ELM (arm64) |
| `org.prowl.torque` | Torque Lite |
| `net.gsantner.geoweather` | GeoWeather |
