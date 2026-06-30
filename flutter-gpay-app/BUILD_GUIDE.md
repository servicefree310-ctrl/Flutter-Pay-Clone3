# GPay Flutter App - Windows Build Guide

## ✅ App Features
- 🔐 OTP Login (demo OTP: **123456**)
- 👆 Biometric / Fingerprint Authentication
- 💸 Send Money (UPI ID, Phone, Contacts)
- 📷 QR Code Scanner & Generator
- 📱 Mobile Recharge (Jio, Airtel, Vi, BSNL)
- 📺 DTH Recharge
- 🔌 Bill Payments (Electricity, Gas, Water, Broadband, etc.)
- 💰 Request Money with QR sharing
- 📊 Spending Analytics with Charts
- 🎁 Offers, Scratch Cards & Rewards
- 🏦 Bank Account Management
- 🌙 Dark/Light Mode
- 📜 Transaction History with filters

---

## 🛠️ Prerequisites (Install on Windows)

### Step 1 — Install Flutter SDK
1. Download from: https://docs.flutter.dev/get-started/install/windows
2. Extract to `C:\flutter`
3. Add `C:\flutter\bin` to your **System PATH**
4. Verify: open Command Prompt → `flutter --version`

### Step 2 — Install Android Studio
1. Download from: https://developer.android.com/studio
2. Install with **Android SDK** and **Android Virtual Device**
3. Run: `flutter doctor --android-licenses` and accept all

### Step 3 — Install Java JDK 17
1. Download from: https://adoptium.net/
2. Set `JAVA_HOME` environment variable to JDK folder

### Step 4 — Run Flutter Doctor
```cmd
flutter doctor
```
Fix any red ✗ items before continuing.

---

## 📦 Project Setup

### Step 1 — Open the project folder
```cmd
cd path\to\flutter-gpay-app
```

### Step 2 — Get all dependencies
```cmd
flutter pub get
```

### Step 3 — Create asset folders
```cmd
mkdir assets\images assets\animations assets\icons
```

---

## 🚀 Running the App

### Option A — Android Emulator
1. Open Android Studio → AVD Manager → Create Virtual Device
2. Choose Pixel 7 (API 34) → Download → Start
3. Run:
```cmd
flutter run
```

### Option B — Physical Android Phone
1. Enable **Developer Options** on phone (tap Build Number 7 times)
2. Enable **USB Debugging**
3. Connect via USB
4. Run:
```cmd
flutter devices    # check your device is listed
flutter run
```

---

## 📱 Build APK (for Android)

### Debug APK (for testing)
```cmd
flutter build apk --debug
```
APK location: `build\app\outputs\flutter-apk\app-debug.apk`

### Release APK (for distribution)
```cmd
flutter build apk --release
```
APK location: `build\app\outputs\flutter-apk\app-release.apk`

### Split APKs (smaller file size)
```cmd
flutter build apk --split-per-abi --release
```
This creates separate APKs for arm64 (most modern phones), armeabi, x86_64.

---

## 🏗️ Build AAB (for Google Play Store)
```cmd
flutter build appbundle --release
```
AAB location: `build\app\outputs\bundle\release\app-release.aab`

---

## 🔑 Release Signing (for Play Store)

### Step 1 — Generate keystore
```cmd
keytool -genkey -v -keystore gpay-release.jks -keyalg RSA -keysize 2048 -validity 10000 -alias gpay
```

### Step 2 — Create `android/key.properties`
```
storePassword=YOUR_STORE_PASSWORD
keyPassword=YOUR_KEY_PASSWORD
keyAlias=gpay
storeFile=../gpay-release.jks
```

### Step 3 — Update `android/app/build.gradle`
Add before `android {`:
```gradle
def keystoreProperties = new Properties()
def keystorePropertiesFile = rootProject.file('key.properties')
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(new FileInputStream(keystorePropertiesFile))
}
```
Add inside `android { buildTypes { release {`:
```gradle
signingConfig signingConfigs.release
```
Add `signingConfigs` block:
```gradle
signingConfigs {
    release {
        keyAlias keystoreProperties['keyAlias']
        keyPassword keystoreProperties['keyPassword']
        storeFile keystoreProperties['storeFile'] ? file(keystoreProperties['storeFile']) : null
        storePassword keystoreProperties['storePassword']
    }
}
```

---

## 🐛 Common Issues

| Error | Fix |
|-------|-----|
| `SDK location not found` | Run `flutter config --android-sdk <path>` |
| `Gradle build failed` | Run `flutter clean` then `flutter pub get` |
| `No devices found` | Enable USB Debugging or start emulator |
| `minSdkVersion` error | Already set to 23 in `android/app/build.gradle` |
| `Camera permission denied` | Accept camera permission when app prompts |
| `BiometricManager` error | Test on real device with fingerprint registered |

---

## 📁 Project Structure

```
lib/
├── main.dart                          # App entry point
├── models/
│   ├── user_model.dart                # User & BankAccount models
│   └── transaction_model.dart         # Transaction & Contact models
├── providers/
│   ├── auth_provider.dart             # Login, OTP, biometric state
│   ├── payment_provider.dart          # Transactions, contacts state
│   └── theme_provider.dart            # Dark/light mode state
├── screens/
│   ├── splash_screen.dart             # Animated splash
│   ├── onboarding/                    # 4-step onboarding
│   ├── auth/                          # Login + OTP screens
│   ├── home/                          # Home dashboard
│   ├── send_money/                    # Send money + payment flow
│   ├── scan_pay/                      # QR scanner + generator
│   ├── recharge/                      # Mobile & DTH recharge
│   ├── bills/                         # Bill payments
│   ├── request_money/                 # Request money + QR share
│   ├── transactions/                  # History + detail screen
│   ├── history/                       # Spending analytics + charts
│   ├── offers/                        # Offers, scratch cards, rewards
│   └── profile/                       # Profile + bank accounts
└── widgets/
    ├── balance_card.dart              # Home balance display
    ├── quick_action_grid.dart         # 8 quick action buttons
    └── transaction_tile.dart          # Transaction list item
```

---

## 🎨 Customization

### Change App Name
In `android/app/src/main/AndroidManifest.xml`:
```xml
android:label="Your App Name"
```

### Change Package Name
In `android/app/build.gradle`:
```gradle
applicationId "com.yourcompany.yourapp"
```
Also update in `AndroidManifest.xml` and `MainActivity.kt`.

### Change Colors
In `lib/main.dart` → `_buildLightTheme()`:
```dart
primary: const Color(0xFF YOUR_COLOR),
```

### Add App Icon
1. Replace `android/app/src/main/res/mipmap-*/ic_launcher.png`
2. Or use `flutter_launcher_icons` package

---

## 📞 Demo Credentials
- **Phone**: Any 10-digit number
- **OTP**: `123456`
- **UPI ID**: Auto-generated as `<first5digits>@okaxis`
