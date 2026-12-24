# Realme Narzo 30A (RMX3171) — RUI 1.0 & RUI 2.0 Safe Debloat & OTA Blocker

A **complete, beginner-friendly** guide to debloat **Realme Narzo 30A (`RMX3171`)** on **BOTH Realme UI 1.0 (Android 10) AND Realme UI 2.0 (Android 11)**, with an optional **Minimal Google Apps** mode and **OTA update blocker**.

Supports **ALL 3 methods**:
- **Method 1:** Non-Root **With PC / Laptop** (interactive `debloat.bat` — choose RUI 1.0 or RUI 2.0 + optional Minimal Google)
- **Method 2:** Non-Root **Without PC** (second phone + OTG + **ADB OTG** app)
- **Method 3:** **Root Users** (**App Manager** / **Termux `su`** / KernelSU)

> **Verified on real hardware:**
> - **Realme UI 1.0 (`RMX3171_11_A.17`):** Passed 2/2 reboots, 0 crashes, 0 OTA alarms
> - **Realme UI 2.0 (`RMX3171_11_C.07`):** **293 → 223 packages**, passed clean reboot, 0 crashes, 0 OTA alarms
>
> **Credit:** Original 2023 guide by **[@karauli01king](https://t.me/Karauli01king)** — upgraded & reboot-verified on both RUI 1.0 and RUI 2.0.

---

## ⚠️ CRITICAL RUI 2.0 Bootloop Warning (Do NOT Remove!)

During live testing on **Realme UI 2.0 (`RMX3171_11_C.07`)**, removing these **2 packages** caused a bootloop / SystemUI crash loop:

| Package | Crash Caught on RUI 2.0 | Status |
| :--- | :--- | :--- |
| `com.heytap.appplatform` | `TelecomService` & `SystemUIService` crash: `Failed to find provider com.heytap.appplatform.settings` | **KEEP on RUI 2.0!** |
| `com.coloros.weather.service` | `SystemUIService` (`ColorQSWeather`) crash: `Failed to find provider com.coloros.weather.service.provider.data` | **KEEP on RUI 2.0!** *(you can still remove `com.coloros.weather2` launcher app)* |

If you ever accidentally removed them and got stuck on the Realme logo:
```bat
adb shell cmd package install-existing --user 0 com.heytap.appplatform
adb shell cmd package install-existing --user 0 com.coloros.weather.service
adb reboot
```

---

## First Step (Methods 1 & 2): Enable USB Debugging

1. Open **Settings → About Phone → Version**.
2. Tap **Build Number / Version Number 7 times** until Developer Mode activates.
3. Open **Settings → Additional Settings → Developer Options** → turn **ON** **USB Debugging**.

---

## Method 1: Non-Root — WITH PC / Laptop (Recommended)

1. Click green **`<> Code` → Download ZIP** and extract.
2. Download **Android SDK Platform Tools** (Windows):
   https://developer.android.com/tools/releases/platform-tools
3. Copy these files from this repo into the `platform-tools` folder (next to `adb.exe`):
   - `debloat.bat`, `restore.bat`
   - `debloat-list.txt` (RUI 1.0)
   - `rui2-debloat-list.txt` (RUI 2.0)
   - `google-minimal-remove.txt` (optional Minimal Google list)
4. Connect your phone via USB (**File Transfer** mode) and tap **Allow** on the USB Debugging popup.
5. Double-click **`debloat.bat`**:
   - Choose **`1`** for Realme UI 1.0 or **`2`** for Realme UI 2.0
   - Choose **`Y`** if you also want the **Minimal Google** setup (removes extra Google apps while keeping Play Store, GMS, Chrome, Dialer, Contacts, Messages, Gboard, Gmail, YouTube & Photos)
6. Wait until **`Done!`**, then **reboot your phone once**.

---

## Method 2: Non-Root — WITHOUT PC (Second Phone + OTG)

1. Enable **USB Debugging** on your Narzo 30A.
2. On a **second Android phone**, install **ADB OTG**:
   https://play.google.com/store/apps/details?id=com.htetznaing.adbotg
3. Connect the **OTG adapter** to the second phone and plug the USB cable into your Narzo 30A.
4. Tap **Allow** on the USB debugging popup, then paste the commands (**without `adb shell`**):
   - **Realme UI 1.0:** [debloat-otg-commands.txt](debloat-otg-commands.txt)
   - **Realme UI 2.0 (with optional Minimal Google):** [rui2-otg-commands.txt](rui2-otg-commands.txt)

---

## Method 3: Root Users (Unlocked Bootloader / Magisk / KernelSU)

1. Use **App Manager**:
   - Play Store: https://play.google.com/store/apps/details?id=com.ksharkapps.appmanager.free
   - Alternate (Telegram): https://t.me/rmx3171important/197
2. Or run commands from [debloat-otg-commands.txt](debloat-otg-commands.txt) / [rui2-otg-commands.txt](rui2-otg-commands.txt) inside **Termux** (`su`).
3. Do **not** remove `com.rifsxd.ksunext` (KernelSU Next) or Magisk manager.

---

## Why Old Guides Didn't Stop OTA Updates

Old lists only removed `com.oppo.otaui` (Settings UI) and `com.nearme.romupdate`. The real background updaters (`com.oppo.ota` and `com.coloros.sau`) keep running with scheduled RTC alarms.

This repo removes `com.oppo.ota`, `com.coloros.sau`, `com.oppo.otaui` (RUI 1.0), and `com.nearme.romupdate` for `--user 0`, and suspends the protected `com.coloros.sauhelper`. Result: **0 OTA/SAU processes & 0 scheduled OTA alarms** after reboot.

---

## Minimal Google Apps Mode (`google-minimal-remove.txt`)

- **KEPT (Essential Daily Google Stack):** Play Store (`vending`), GMS, GSF, WebView, Chrome, Dialer, Contacts, Messages, Gboard, Gmail, YouTube, Photos, DocumentsUI, PermissionController & core Android network/media modules.
- **REMOVED (Optional Extras):** Assistant, Digital Wellbeing, Android Auto, Google Wallet/NFC, Google App (`quicksearchbox`), AR Core, Lens, TalkBack, Feedback, Location History, Print Recommendation, Work OOB Config, Files by Google, Google Restore, Search Selector, Calendar, Keep, Maps, Carrier Services (`ims`).

*(Edit `google-minimal-remove.txt` before running if you want to keep Maps, Calendar, Keep, etc.)*

---

## Repo Files

| File | Purpose |
| :--- | :--- |
| `debloat.bat` | Interactive Windows debloat script (RUI 1.0 / RUI 2.0 + optional Minimal Google) |
| `restore.bat` | Interactive Windows restore script |
| `debloat-list.txt` | Realme UI 1.0 (`RMX3171_11_A.17`) safe package list |
| `rui2-debloat-list.txt` | Realme UI 2.0 (`RMX3171_11_C.07`) safe package list |
| `google-minimal-remove.txt` | Optional extra Google apps to remove for Minimal Google setup |
| `debloat-otg-commands.txt` | RUI 1.0 copy-paste commands for ADB OTG / Termux |
| `rui2-otg-commands.txt` | RUI 2.0 + Minimal Google copy-paste commands for ADB OTG / Termux |

---

## Credits & License

- Original guide & community links: **[@karauli01king](https://t.me/Karauli01king)**
- RUI 1.0 & RUI 2.0 verification, bootloop fixes, Minimal Google mode & scripts: **KarauliKing**
- License: [MIT](LICENSE)
