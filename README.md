# device-sony-griffin-android_packages_apps_CameraBeauty

Sony Portrait Selfie (`CameraBeauty-Pdx223`, `com.sonymobile.addoncamera.portraitselfie`), patched for **Sony Xperia 1 (`device-sony-griffin`, J9110)** Android 15 (`67.2.A.X.XXX`) and Android 17 (`73.1.A.X.XXX`).

## Patches

- `smali/com/arcsoft/camera/utils/SignatureChecker.smali` & `CameraActivity.smali` — Bypasses caller signature validation (`SignatureChecker.isAvailable()` → `true`) so Portrait Selfie launches under testkey-signed `SomcPhotoPro` / launcher intents without exiting.
