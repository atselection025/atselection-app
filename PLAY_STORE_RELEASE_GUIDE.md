# AT Selection — Google Play Store Release Checklist

This project is prepared for both **Web (`https://atselection-app.web.app`)** and **Google Play (`in.atselection.at_selection_app`)**.

## Already Configured in Repository
- **Native Android WhatsApp Intent Launcher**: [`MainActivity.kt`](android/app/src/main/kotlin/in/atselection/at_selection_app/MainActivity.kt) + [`whatsapp_opener_io.dart`](lib/whatsapp_opener_io.dart) + `<queries>` in [`AndroidManifest.xml`](android/app/src/main/AndroidManifest.xml) open WhatsApp directly for OTP requests, card orders, cart checkout, and transport Bilty inquiries.
- **AT Selection Android App Icons**: Generated in all `android/app/src/main/res/mipmap-*/ic_launcher.png` folders.
- **Play Console Graphics Ready**:
  - `512x512` App Icon: [`play_store_assets/play_store_icon_512.png`](play_store_assets/play_store_icon_512.png)
  - `1024x500` Feature Graphic: [`play_store_assets/feature_graphic_1024x500.png`](play_store_assets/feature_graphic_1024x500.png)
- **Privacy Policy Page**: Hosted at `https://atselection-app.web.app/privacy.html` ([`web/privacy.html`](web/privacy.html)).
- **Android Release Signing Config**: [`android/app/build.gradle.kts`](android/app/build.gradle.kts) reads `android/key.properties` when present (and sets `minSdk >= 23` for `firebase_auth`).

---

## Option A (Recommended): Build Signed Play Store `.aab` on GitHub Actions (`atselection025/atselection-app`)

A workflow is included at [`.github/workflows/android-playstore.yml`](.github/workflows/android-playstore.yml) so GitHub's Ubuntu runners compile your `.aab` and `.apk` cleanly without needing Android Studio or Windows Developer Mode locally.

1. Push the `at_selection_app` folder contents to `https://github.com/atselection025/atselection-app`.
2. On any machine with `keytool` (or in GitHub Cloud Shell / Mac / Linux), create your upload keystore once:
   ```bash
   keytool -genkey -v -keystore upload-keystore.jks -storetype JKS -keyalg RSA -keysize 2048 -validity 10000 -alias upload
   base64 -w 0 upload-keystore.jks
   ```
3. In GitHub repo **Settings -> Secrets and variables -> Actions**, add 4 Repository Secrets:
   - `KEYSTORE_BASE64`: the single-line base64 string of `upload-keystore.jks`
   - `STORE_PASSWORD`: your keystore password
   - `KEY_PASSWORD`: your key password
   - `KEY_ALIAS`: `upload`
4. Run the **Build Android Play Store AAB & APK** action (or push to `main`) and download `app-release.aab` and `app-release.apk` from the workflow **Artifacts**.

---

## Option B: Build Locally on Windows (Requires Android Studio + Developer Mode)

1. **Install Android Studio / Android SDK & Enable Windows Developer Mode**
   - Install Android Studio (includes Android SDK, Gradle, and Java `keytool`).
   - Run `start ms-settings:developers` on Windows and enable **Developer Mode** (required by Flutter for plugin symlinks during `flutter pub get` / Android builds).
   - Run `flutter doctor` and accept Android licenses (`flutter doctor --android-licenses`).

2. **Create Upload Keystore & `android/key.properties`**
   ```powershell
   keytool -genkey -v -keystore c:\Users\attar\Documents\atselection_apps\at_selection_app\android\upload-keystore.jks -storetype JKS -keyalg RSA -keysize 2048 -validity 10000 -alias upload
   ```
   Copy `android/key.properties.example` to `android/key.properties` and enter your store/key passwords (`android/key.properties` and `*.jks` are ignored by git).

3. **Build Signed Android App Bundle (`.aab`)**
   ```powershell
   cd c:\Users\attar\Documents\atselection_apps\at_selection_app
   flutter pub get
   flutter build appbundle --release
   ```
   Output bundle: `build\app\outputs\bundle\release\app-release.aab` (also increment version in `pubspec.yaml` like `1.0.0+2` on every subsequent upload).

4. **Owner Google Sign-In SHA-1 & Reviewer Demo OTP (Mandatory for Play Review)**
   - In Play Console **App Access**, declare restricted access and enter a **pre-approved Demo Mobile Number + 4-Digit OTP** generated from **`https://atselection-app.web.app/?owner=1`** (`24 Hrs` or extended before review), so Google Play reviewers can unlock and inspect the catalog.
   - *(Optional for Android native Owner Desk)* Enable Email/Password for `atselection025@gmail.com` in Firebase Auth Console, or add your Play App Signing SHA-1 / upload SHA-1 to Firebase Project Settings (`atselection-app` Android app).
   - Upload `play_store_icon_512.png`, `feature_graphic_1024x500.png`, mobile screenshots, set Privacy Policy URL to `https://atselection-app.web.app/privacy.html`, and submit!
