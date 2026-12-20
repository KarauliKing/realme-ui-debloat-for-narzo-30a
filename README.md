# Realme Narzo 30A (RMX3171) — Complete Debloat & OTA Blocker Guide

A **complete, beginner-friendly** guide to debloat **Realme Narzo 30A (`RMX3171`)** running **Realme UI 1.0 (Android 10, `RMX3171_11_A.17`)** and **permanently stop automatic OTA software updates**.

Supports **ALL 3 methods** (no bootloader unlock needed for Methods 1 & 2):
- **Method 1:** Non-Root **With PC / Laptop** (one-click `debloat.bat` or manual ADB)
- **Method 2:** Non-Root **Without PC** (using another phone + OTG cable + ADB OTG app)
- **Method 3:** **Root Users** (App Manager app / Termux)

> **Tested Result (2026):** Passed **2/2 reboots** (~44s boot time, **0 bootloops**, **0 crash logs**, **0 active OTA/SAU alarms**). Keeps **all Google apps** and **core banking/UPI/TEE services** intact by default.
>
> **Credit:** Original 2023 guide by **[@karauli01king](https://t.me/Karauli01king)** — upgraded and verified on live `RMX3171_11_A.17` hardware.

> **Disclaimer:** Back up important photos, WhatsApp chats, and files before starting. Use at your own risk. Never run `pm uninstall` without `--user 0`.

---

## Tested Device Info

| Field | Value |
| :--- | :--- |
| Device | Realme Narzo 30A (`RMX3171`) |
| OS / UI | Android 10 / Realme UI 1.0 (ColorOS V7.2) |
| Build | `RMX3171_11.A.17_0170_202106040038` |
| Bootloader | Locked (Methods 1 & 2) / Unlocked (Method 3) |
| Reboot Verification | Passed 2/2 reboots (0 crashes, 0 OTA alarms left) |

---

## Why Old Guides Didn't Stop OTA Updates

The original 2023 debloat list only removed **`com.oppo.otaui`** (just the **Settings UI screen**) and **`com.nearme.romupdate`**. Even after removing those, Realme UI 1.0's **actual background updater engines** keep running with scheduled RTC alarms:

| Package | What It Does | Action Taken |
| :--- | :--- | :--- |
| `com.oppo.ota` | Main OTA updater (`CHECK_NEW_VERSION_UPDATE`, `CHECK_UPDATE_DI`, `STATE_TRACKER_ACTION`) | **Uninstalled (`--user 0`)** |
| `com.coloros.sau` | System Auto Update (`CHECK_SYS_APP_UPDATE`, `CHECK_ZIP_UPDATE`, `CHECK_HOTFIX_UPDATE`, `SCREENOFF_UPGRADE_EXECUTE`) | **Uninstalled (`--user 0`)** |
| `com.oppo.otaui` | Software Update Settings UI | Uninstalled (`--user 0`) |
| `com.nearme.romupdate` | Background config / ROM update | Uninstalled (`--user 0`) |
| `com.coloros.sauhelper` | ColorOS-protected helper (`DELETE_FAILED_INTERNAL_ERROR`) | **Suspended & force-stopped** |

After rebooting, **0 OTA/SAU processes** and **0 scheduled OTA RTC alarms** remain.

---

## First Step (For Methods 1 & 2): Enable USB Debugging

1. Open **Settings** → **About Phone** → **Version**.
2. Tap **Build Number** (or **Version Number**) **7 times** until you see *"You are now in Developer Mode"*.
3. Go to **Settings** → **Additional Settings** → **Developer Options**.
4. Turn **ON** **USB Debugging**.

---

## Method 1: Non-Root — WITH PC or Laptop (Recommended)

### Option A: One-Click Script (Easiest for Beginners)
1. Click the green **`<> Code`** button on this page → **Download ZIP** → extract it.
2. Download **Android SDK Platform Tools** for Windows from Google:
   https://developer.android.com/tools/releases/platform-tools
3. Extract `platform-tools` and install USB drivers if Windows doesn't detect your phone.
4. Copy **`debloat.bat`**, **`restore.bat`**, and **`debloat-list.txt`** into the **`platform-tools`** folder (right next to `adb.exe`).
5. Connect your phone via USB (choose **File Transfer** mode) and tap **Allow** on the *"Allow USB debugging?"* popup.
6. Double-click **`debloat.bat`**, verify your device appears as `device`, type **`Y`**, and press **Enter**.
7. Wait ~30–60 seconds until **`Done!`**, then reboot your phone.

### Option B: Manual ADB Commands (PowerShell / CMD)
Open Command Prompt / PowerShell inside `platform-tools` and check connection:
```bat
adb devices
```
Then run the OTA blocker commands:
```bat
adb shell pm uninstall -k --user 0 com.oppo.ota
adb shell pm uninstall -k --user 0 com.coloros.sau
adb shell pm uninstall -k --user 0 com.oppo.otaui
adb shell pm uninstall -k --user 0 com.nearme.romupdate
adb shell am force-stop com.coloros.sauhelper
adb shell pm suspend --user 0 com.coloros.sauhelper
```
And for the full safe debloat list, see [debloat-list.txt](debloat-list.txt) (prefix each package with `adb shell pm uninstall -k --user 0 `).

---

## Method 2: Non-Root — WITHOUT PC or Laptop (Needs Another Phone + OTG)

> **Note:** You need a **second Android phone** and an **OTG adapter** + **USB data cable**.

1. Enable **Developer Options** and **USB Debugging** on your **Realme Narzo 30A** (see steps above).
2. On the **second phone**, install **ADB OTG**:
   - Play Store: https://play.google.com/store/apps/details?id=com.htetznaing.adbotg
3. Connect the **OTG adapter** to the **second phone**, and plug the USB data cable into your **Realme Narzo 30A**.
4. Open **ADB OTG** on the second phone and tap **Allow** on the *"Allow USB debugging?"* popup on your Narzo 30A.
5. Run the commands **without `adb shell` prefix** — full copy-paste file: [debloat-otg-commands.txt](debloat-otg-commands.txt)

Example (OTA blocker via ADB OTG):
```sh
pm uninstall -k --user 0 com.oppo.ota
pm uninstall -k --user 0 com.coloros.sau
pm uninstall -k --user 0 com.oppo.otaui
pm uninstall -k --user 0 com.nearme.romupdate
am force-stop com.coloros.sauhelper
pm suspend --user 0 com.coloros.sauhelper
```

---

## Method 3: Root Users (Unlocked Bootloader)

If your phone is rooted (Magisk / KernelSU), you can either:
1. Use a root app manager to disable/remove apps from [debloat-list.txt](debloat-list.txt):
   - **App Manager (Play Store):** https://play.google.com/store/apps/details?id=com.ksharkapps.appmanager.free
   - **Alternate Download (Telegram):** https://t.me/rmx3171important/197
2. Or run commands directly in **Termux** (`su`):
   ```sh
   su
   pm uninstall -k --user 0 com.oppo.ota
   pm uninstall -k --user 0 com.coloros.sau
   ```

> **Tip:** Even with root, prefer **disabling / uninstalling for `--user 0`** over deleting APKs from `/system` so you can always restore them safely.

---

## What Gets Removed (Safe Default — Keeps All Google Apps)

Full list: [debloat-list.txt](debloat-list.txt) | OTG copy-paste list: [debloat-otg-commands.txt](debloat-otg-commands.txt)

- **OTA / System Updates:** `com.oppo.ota`, `com.oppo.otaui`, `com.coloros.sau`, `com.nearme.romupdate` (`com.coloros.sauhelper` suspended)
- **Realme / HeyTap Bloat & Ads:** `com.coloros.phonemanager` (Phone Manager), `com.heytap.usercenter` (Realme/HeyTap Account), `com.heytap.colorfulengine`, `com.heytap.pictorial` (Glance), `com.heytap.browser`, `com.heytap.cloud`, `com.heytap.habit.analysis`, `com.heytap.openid`, `com.nearme.statistics.rom`, `com.nearme.atlas`, `com.realme.securitycheck`
- **Facebook Stubs & Partner Config:** `com.facebook.system`, `com.facebook.appmanager`, `com.facebook.services`, `android.autoinstalls.config.oppo`, `com.android.email.partnerprovider`, `com.android.providers.partnerbookmarks`, `com.android.bookmarkprovider`, `com.oppo.partnerbrowsercustomizations`
- **Telemetry / Debug Junk:** `com.oppo.logkit`, `com.oppo.qualityprotect`, `com.oppo.oppopowermonitor`, `com.oppo.resmonitor`, `com.oppo.postmanservice`, `com.oppo.rftoolkit`, `com.oppo.lfeh`, `com.debug.loggerui`
- **Extra ColorOS / Stock Apps:** `gamespace`, `healthcheck`, `healthservice`, `afterservice`, `operationManual`, `backuprestore`, `backuprestore.remoteservice`, `wifibackuprestore`, `weather2`, `weather.service`, `widget.smallweather`, `floatassistant`, `smartsidebar`, `focusmode`, `ocrscanner`, `ocrservice`, `ocs.opencapabilityservice`, `securepay`, `deepthinker`, `oppomultiapp`, `oshare`, `compass2`, `video`, `activation`, `quicksearchbox`, `oppo.music`, `encryption` (Private Safe), `fmradio`, `wallpaper.livepicker`

*(Note: `oplus`, `com.coloros.childrenspace`, `com.opos.cs`, and `com.finshell.fin` from older guides are not present on `RMX3171_11_A.17`.)*

### Optional Google Apps (NOT Removed by Default)
If you want to remove extra Google apps too, you can run these manually (**skip any app you use**):
```bat
adb shell pm uninstall -k --user 0 com.google.android.calendar
adb shell pm uninstall -k --user 0 com.google.android.apps.wellbeing
adb shell pm uninstall -k --user 0 com.google.android.projection.gearhead
adb shell pm uninstall -k --user 0 com.google.android.apps.googleassistant
adb shell pm uninstall -k --user 0 com.google.android.apps.nbu.files
adb shell pm uninstall -k --user 0 com.google.android.googlequicksearchbox
adb shell pm uninstall -k --user 0 com.google.android.apps.maps
adb shell pm uninstall -k --user 0 com.google.android.apps.nbu.paisa.user   :: Google Pay (skip if you use GPay/UPI)
```
*(In ADB OTG, remove the `adb shell ` prefix.)*

---

## Intentionally Kept (Do NOT Remove)

- **All Google Apps** (`com.google.*`, Play Store, Chrome, Gmail, YouTube, Dialer, Contacts, Messages, Photos, GPay, Keep, etc.)
- **Core System (Bootloop Risk):** `oppo`, `com.coloros.athena`, `com.coloros.safecenter`, `com.coloros.securitypermission`, `com.coloros.oppoguardelf`, `com.coloros.notificationmanager`, `com.coloros.appmanager`
- **Settings Stability:** `com.heytap.mcs` (removing can crash *Settings → App Management* on Realme UI 1.0)
- **Fingerprint / Banking / UPI:** `com.tencent.soter.soterserver`, `com.trustonic.teeservice`
- **Essential Stock Apps:** Camera, Gallery, Calculator, Clock, File Manager, Sound Recorder, Screenshot, Screen Recorder, Printing, Dirac Audio

---

## Known Realme UI 1.0 Quirks

### Theme Store (`com.heytap.themestore`) Comes Back After Reboot
- ColorOS blocks `pm uninstall` for Theme Store (`Failure [DELETE_FAILED_INTERNAL_ERROR]`).
- `debloat.bat` disables it, suspends it, force-stops it, and restricts its background data.
- **Confirmed across 2 reboots:** ColorOS resets Theme Store to `enabled` on every boot (so the icon returns), **but** `suspended=true` and background data restriction **persist across reboots**.
- To hide the icon again after a reboot:
  ```bat
  adb shell pm disable-user --user 0 com.heytap.themestore
  ```

### Lock Assistant (`com.coloros.lockassistant`)
- Protected by ColorOS (`DELETE_FAILED_INTERNAL_ERROR`); suspended via `pm suspend --user 0`.

---

## How to Restore Apps / Re-Enable OTA Updates

### Restore Everything (PC)
Double-click **`restore.bat`** inside `platform-tools`, type **`Y`**, and reboot your phone.

### Re-Enable OTA Updates Only
```bat
adb shell cmd package install-existing --user 0 com.oppo.ota
adb shell cmd package install-existing --user 0 com.coloros.sau
adb shell cmd package install-existing --user 0 com.oppo.otaui
adb shell cmd package install-existing --user 0 com.nearme.romupdate
adb shell pm unsuspend --user 0 com.coloros.sauhelper
```

### Restore Any Single App
```bat
adb shell cmd package install-existing --user 0 <package_name>
adb shell pm enable --user 0 <package_name>
adb shell pm unsuspend --user 0 <package_name>
```
*(In ADB OTG / Termux, run the same commands without `adb shell `.)*

---

## Common Troubleshooting

| Problem | Fix |
| :--- | :--- |
| `adb not found in PATH` | Put `debloat.bat`, `restore.bat`, and `debloat-list.txt` inside the `platform-tools` folder (next to `adb.exe`). |
| Device shows `unauthorized` | Unlock your phone and tap **Allow** on the *"Allow USB debugging?"* popup. |
| Device list is empty | Try another USB cable/port, keep **USB Debugging** ON, switch USB mode to **File Transfer**. |
| `Failure [DELETE_FAILED_INTERNAL_ERROR]` | Normal for ColorOS-protected packages (`sauhelper`, `themestore`, `lockassistant`). Suspend them instead. |
| ADB OTG not detecting phone | Make sure the **OTG adapter** is on the helper phone and **USB Debugging** is ON on the Narzo 30A. |

---

## Credits

- Original guide & community links: **[@karauli01king](https://t.me/Karauli01king)**
- Upgraded `RMX3171_11_A.17` OTA blocker, reboot verification & Windows scripts: **KarauliKing**

## License

[MIT](LICENSE)
