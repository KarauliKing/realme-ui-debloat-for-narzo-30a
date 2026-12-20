# Realme Narzo 30A (RMX3171) — Realme UI 1.0 Safe Debloat & OTA Blocker

A simple, **beginner-friendly** ADB debloat script & OTA update blocker for **Realme Narzo 30A (`RMX3171`)** running **Realme UI 1.0 (Android 10, `RMX3171_11_A.17`)** — works with a **locked bootloader** and **no root required**.

- Stops automatic Realme / ColorOS OTA software updates completely
- Removes 46+ bloatware, ads, telemetry, Phone Manager & HeyTap account apps
- Keeps **all Google apps** (Play Store, Chrome, Gmail, YouTube, GPay, etc.) safe
- Keeps **banking/fingerprint apps** & core system services working
- **Tested across 2 reboots** (~44 seconds boot time, 0 bootloops, 0 crashes)
- **100% reversible** using `restore.bat` (nothing is permanently deleted)

> **Warning / Disclaimer:** Back up your important photos, WhatsApp chats, and files before starting. Use at your own risk. Never run `pm uninstall` without `--user 0`.

---

## Tested Device Info

| Field | Value |
| :--- | :--- |
| Device | Realme Narzo 30A (`RMX3171`) |
| OS / UI | Android 10 / Realme UI 1.0 (ColorOS V7.2) |
| Build | `RMX3171_11.A.17_0170_202106040038` |
| Bootloader | Locked (No Root) |
| Reboot Test | Passed 2/2 reboots (0 crashes, 0 OTA alarms left) |

---

## Beginner Step-by-Step Guide (Windows)

You don't need any coding knowledge! Just follow these steps carefully:

### Step 1: Back Up Your Data (Recommended)
Save important photos, PDFs, and WhatsApp chats before modifying system apps.

### Step 2: Turn On USB Debugging on Your Phone
1. Open **Settings** → **About Phone** → **Version**.
2. Tap **Build Number** (or **Baseband & Kernel → Build Number**) **7 times** quickly until you see *"You are now in Developer Mode"*.
3. Go back to **Settings** → **Additional Settings** → **Developer Options**.
4. Turn **ON** **USB Debugging**.

### Step 3: Download This Repo & Android Platform Tools (ADB)
1. On this GitHub page, click the green **`<> Code`** button → **Download ZIP**, then extract it.
2. Download **SDK Platform Tools for Windows** from Google's official page:
   https://developer.android.com/tools/releases/platform-tools
3. Extract the `platform-tools` zip file.
4. Copy **`debloat.bat`**, **`restore.bat`**, and **`debloat-list.txt`** from this repo into the **`platform-tools`** folder (right next to `adb.exe`).

### Step 4: Connect Your Phone to Your PC
1. Plug your phone into your PC using a good USB cable.
2. On your phone screen, select **File Transfer / Android Auto** if asked.
3. A popup will appear: **"Allow USB debugging?"** → tick *"Always allow from this computer"* and tap **Allow**.

### Step 5: Run `debloat.bat`
1. Inside the `platform-tools` folder, double-click **`debloat.bat`**.
2. Check that your phone's serial number appears followed by `device` (not `unauthorized` or empty).
3. Type **`Y`** and press **Enter**.
4. Wait ~30–60 seconds until it says **`Done!`**.
5. Reboot your phone once to verify everything runs smoothly!

---

## Why OTA Updates Keep Coming (Even After Removing `com.oppo.otaui`)

Many online guides tell you to remove only `com.oppo.otaui` (which is **just the Settings UI screen**) and `com.nearme.romupdate`. On Realme UI 1.0, the **actual background update engines** keep running with scheduled RTC alarms:

| Package | What It Does | Action Taken |
| :--- | :--- | :--- |
| `com.oppo.ota` | Main OTA updater (`CHECK_NEW_VERSION_UPDATE`, `STATE_TRACKER_ACTION`) | Uninstalled (`--user 0`) |
| `com.coloros.sau` | System Auto Update (`CHECK_SYS_APP_UPDATE`, `CHECK_ZIP_UPDATE`, `CHECK_HOTFIX_UPDATE`, `SCREENOFF_UPGRADE_EXECUTE`) | Uninstalled (`--user 0`) |
| `com.oppo.otaui` | Software Update Settings UI | Uninstalled (`--user 0`) |
| `com.nearme.romupdate` | Background config / ROM update | Uninstalled (`--user 0`) |
| `com.coloros.sauhelper` | Protected helper service (`DELETE_FAILED_INTERNAL_ERROR`) | **Suspended & force-stopped** |

After rebooting, **0 OTA/SAU processes** and **0 scheduled OTA RTC alarms** remain.

---

## What Gets Removed / Disabled

Full package list: [debloat-list.txt](debloat-list.txt)

- **OTA / Update Blockers:** `com.oppo.ota`, `com.oppo.otaui`, `com.coloros.sau`, `com.nearme.romupdate` (plus `com.coloros.sauhelper` suspended)
- **Realme / HeyTap Bloat & Ads:** `com.coloros.phonemanager` (Phone Manager), `com.heytap.usercenter` (Realme/HeyTap Account), `com.heytap.colorfulengine`, `com.heytap.pictorial` (Lock Screen Magazine / Glance), `com.heytap.browser`, `com.heytap.cloud`, `com.heytap.habit.analysis`, `com.heytap.openid`, `com.nearme.statistics.rom`, `com.nearme.atlas`, `com.realme.securitycheck`
- **Facebook Stubs & Auto-Installs:** `com.facebook.system`, `com.facebook.appmanager`, `com.facebook.services`, `android.autoinstalls.config.oppo`, `com.android.email.partnerprovider`, `com.android.providers.partnerbookmarks`, `com.android.bookmarkprovider`, `com.oppo.partnerbrowsercustomizations`
- **Debug / Telemetry Junk:** `com.oppo.logkit`, `com.oppo.qualityprotect`, `com.oppo.oppopowermonitor`, `com.oppo.resmonitor`, `com.oppo.postmanservice`, `com.oppo.rftoolkit`, `com.oppo.lfeh`, `com.debug.loggerui`
- **Extra ColorOS / Stock Apps:** `gamespace`, `healthcheck`, `healthservice`, `afterservice`, `operationManual`, `backuprestore`, `backuprestore.remoteservice`, `wifibackuprestore`, `weather2`, `weather.service`, `widget.smallweather`, `floatassistant`, `smartsidebar`, `focusmode`, `ocrscanner`, `ocrservice`, `ocs.opencapabilityservice`, `securepay`, `deepthinker`, `oppomultiapp`, `oshare`, `compass2`, `video`, `activation`, `quicksearchbox`, `oppo.music`, `encryption` (Private Safe), `fmradio`, `wallpaper.livepicker`

### What Is Intentionally Kept (Do NOT Remove)
- **All Google Apps** (`com.google.*`, Play Store, Chrome, Gmail, YouTube, Dialer, Contacts, Messages, Photos, GPay, Keep, etc.)
- **Core System (Bootloop Risk):** `oppo`, `com.coloros.athena`, `com.coloros.safecenter`, `com.coloros.securitypermission`, `com.coloros.oppoguardelf`, `com.coloros.notificationmanager`, `com.coloros.appmanager`
- **Settings Stability:** `com.heytap.mcs` (removing can crash *Settings → App Management* on Realme UI 1.0)
- **Fingerprint / Banking / UPI:** `com.tencent.soter.soterserver`, `com.trustonic.teeservice`
- **Useful Stock Apps:** Camera, Gallery, Calculator, Clock, File Manager, Sound Recorder, Screenshot, Screen Recorder, Printing, Dirac Audio

---

## Known Realme UI 1.0 Quirks

### 1. Theme Store (`com.heytap.themestore`) Comes Back After Reboot
- ColorOS blocks `pm uninstall` for Theme Store (`Failure [DELETE_FAILED_INTERNAL_ERROR]`).
- `debloat.bat` disables it, suspends it, force-stops it, and blocks its background data.
- **Confirmed across 2 reboots:** ColorOS resets Theme Store to `enabled` on every boot (so the icon reappears), **but** `suspended=true` and background data restriction **persist across reboots** (so it stays blocked).
- To hide the icon again after a reboot:
  ```bat
  adb shell pm disable-user --user 0 com.heytap.themestore
  ```

### 2. Lock Assistant (`com.coloros.lockassistant`)
- Protected by ColorOS (`DELETE_FAILED_INTERNAL_ERROR`); suspended via `pm suspend --user 0`.

---

## How to Restore Apps

### Restore Everything
Double-click **`restore.bat`** inside your `platform-tools` folder, press `Y`, then reboot your phone.

### Restore Just One App
Open Command Prompt inside `platform-tools` and run:
```bat
adb shell cmd package install-existing --user 0 <package_name>
adb shell pm enable --user 0 <package_name>
adb shell pm unsuspend --user 0 <package_name>
```
Example (to restore Phone Manager):
```bat
adb shell cmd package install-existing --user 0 com.coloros.phonemanager
```

---

## Common Troubleshooting

| Problem | Fix |
| :--- | :--- |
| `adb not found in PATH` | Copy `debloat.bat`, `restore.bat`, and `debloat-list.txt` inside the `platform-tools` folder (next to `adb.exe`). |
| Device shows `unauthorized` | Unlock your phone screen, look for the *"Allow USB debugging?"* popup, and tap **Allow**. |
| Device list is empty | Try another USB cable/port, make sure **USB Debugging** is ON, and switch USB mode to **File Transfer**. |
| `Failure [DELETE_FAILED_INTERNAL_ERROR]` | Normal for ColorOS-protected packages (`sauhelper`, `themestore`, `lockassistant`). The script automatically suspends them instead. |
| Want to install an official update later? | Run `restore.bat` and reboot your phone. |

---

## License

[MIT](LICENSE)
