# Infinix Hot 60i — De-XOS, Partial De-Google & FOSS Stack

Rootless ADB debloat scripts and a curated FOSS replacement list for the **Infinix Hot 60i** (Android 15 / XOS 15).

- **De-XOS:** Removes Transsion adware, telemetry, bloatware, live wallpapers, preloads, and XOS AI services.
- **Partial De-Google:** Removes Google telemetry, Assistant, and unused media bloat while **preserving** Google Play Services, Play Store, WebView, Gboard, and banking/notification compatibility.
- **FOSS Replacements:** Includes an Obtainium-ready URL list (`foss/obtainium-urls.txt`) linking directly to GitHub, GitLab, and Codeberg releases.

---

## Critical Warnings (Do NOT Remove These)

Do not add the following packages to the removal scripts:

- `com.hoffnung` — Removing this causes a **black lock screen / soft-brick** on Infinix phones after reboot.
- `com.transsion.hilauncher` / `com.transsion.XOSLauncher` / `com.transsion.launcher3` — XOS hardcodes the **Recents (App Switcher)** screen to the stock launcher. Install a third-party launcher (Lawnchair/Kvaesitso) and set it as default, **but keep the stock launcher installed**.
- `com.transsion.batterylab` & `com.transsion.zahooc` — Breaks the **Battery & Power Saving** menu in Settings.
- `com.transsion.microintelligence` — Breaks **Action & Gestures** and gesture navigation.
- `com.google.android.gms`, `com.google.android.gsf`, `com.android.vending`, `com.google.android.webview` — Needed for Play Store, push notifications, and banking apps.

> **Tip:** Install your replacement browser, gallery, and file manager **before** uncommenting and removing Chrome or XOS stock utilities.

---

## Prerequisites

1. Download [Android Platform Tools](https://developer.android.com/tools/releases/platform-tools) and ensure `adb` is in your PATH (or copy the script into the `platform-tools` folder).
2. On your Hot 60i: **Settings → My Phone → Version info** → tap **Build number** 7 times.
3. Go to **Settings → System → Developer options** and enable **USB debugging**.
4. Connect via USB, unlock the phone, and tap **Allow** on the USB debugging prompt.

---

## Usage

### Windows
Run `scripts\debloat_hot60i.bat` (edit the file first to remove `REM ` from any optional lines you want to include).

### Linux / macOS
```bash
chmod +x scripts/debloat_hot60i.sh scripts/restore_app.sh
./scripts/debloat_hot60i.sh