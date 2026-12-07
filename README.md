# CR Voice Match Fix

A lightweight, universal root module for **Magisk, APatch, and KernelSU** that resolves audio capture conflicts between any call recorders (such as **Basic Call Recorder (BCR)** or third-party VoIP recorders) and **Google Voice Match** ("Hey Google").

## The Problem
On many custom ROMs (LineageOS, crDroid, etc.) and devices with older audio HALs, Google's background hotword detection service (`AlwaysOnHotwordDetector` / `GsaVoiceInteractionService`) holds exclusive access to the microphone input stream. When a cellular or VoIP call starts, call recorders fail to open the audio stream, resulting in silent recordings or immediate errors.

## How It Works
The module runs an event-driven shell daemon (`service.sh`) that monitors Android window manager events (`logcat -b events`):
1. When a call screen (`InCallActivity`, `VoipActivity`, or `VoIP`) resumes, it temporarily revokes the `ASSISTANT` role from `com.google.android.googlequicksearchbox` and stops the background process, freeing the microphone for call recording.
2. Once the call task is removed, it automatically restores the `ASSISTANT` role and `voice_interaction_service` settings.

* Zero battery drain (purely event-driven via `logcat`).
* Does not require Zygisk or Xposed/LSPosed.
* Works across cellular dialers and VoIP apps.

## Compatibility
* **Root Solutions:** Magisk 20.4+, APatch, KernelSU
* **Android Versions:** Android 10 – 16

## Installation
1. Download the latest `cr_gsa_fix.zip` from the [Releases](https://github.com/shekanya23/CR-Voice-Match-Fix/releases) page.
2. Flash the ZIP archive in **Magisk**, **APatch**, or **KernelSU**.
3. Reboot your device.

## Custom Dialers & VoIP Apps
If you use a third-party dialer or a VoIP messenger whose call screen uses a different Activity name and Voice Match is not paused automatically, please [open an Issue](https://github.com/Username/bcr-voicematch-fix/issues) and share the `wm_on_resume_called` line from `logcat -b events` so it can be added to the module.

## Support & Donate
If this module helped fix call recording on your device, you can support the project:
* **TON / USDT (TON):** `UQDloClHSrEbpznakcBqdV7OpkjlkqZdfR-ox0bIpOlWDisa`
* **USDT (TRC20):** `TDXJxjeeXdQt46LhWa2iC1BTCm8xu8Su43`

## License
This project is licensed under the **GNU General Public License v3.0** — see the [LICENSE](LICENSE) file for details.
