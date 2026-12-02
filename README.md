# 📱 ichargeON – Power Bank Rental App

**ichargeON** is a Flutter-based mobile application that enables users to rent and return power banks from various locations seamlessly. This app follows **Clean Architecture** principles, ensuring separation of concerns and scalability.

---

## 🚀 Features

- Power bank rental and return
- User authentication
- Real-time location tracking with Google Maps
- QR code-based power bank station scanning
- Payment integration (Razorpay)
- Document verification with scanner and face API
- Notification support (Firebase Cloud Messaging)
- Multilingual and responsive UI

---

## 🧱 Project Structure (Clean Architecture)

``` bash

lib/
│
├── core/                  # Shared utilities and base classes
├── data/                  # Data layer (models, datasources, repositories)
├── domain/                # Domain layer (entities, repositories, usecases)
├── presentation/          # UI layer (widgets, screens, blocs)
│   ├── screens/
│   ├── widgets/
│   └── blocs/
├── di/                    # Dependency injection setup
├── routes/                # Navigation (GoRouter)
├── services/              # Firebase, Location, Notification services
└── main.dart              # App entry point

````

---

## 🧰 Getting Started

### 📦 Prerequisites

- Flutter SDK: `3.16.9` or higher
- Dart SDK: `>=3.5.3 <4.0.0`
- Android Studio / Xcode
- Firebase project with Cloud Messaging enabled

### ⚙️ Setup Instructions

1. **Clone the repo:**

```bash
git clone https://github.com/your-org/ichargeon.git
cd ichargeon
````

2.**Install dependencies:**

```bash
flutter pub get
```

3.**Generate files (freezed, json):**

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

4.**Run the app:**

```bash
flutter run
```

---

## 🏗️ Building a Release APK or App Bundle

To create a signed release build:

Configure release signing, then update your `android/app/build.gradle`:

```gradle
signingConfigs {
    release {
        keyAlias keystoreProperties['keyAlias']
        keyPassword keystoreProperties['keyPassword']
        storeFile file(keystoreProperties['storeFile'])
        storePassword keystoreProperties['storePassword']
    }
}
```

Then run:

```bash
flutter build apk --release
```

```bash
flutter build appbundle --release
```

---

## 📦 Key Dependencies

| Package                    | Use Case             |
| -------------------------- | -------------------- |
| `go_router`                | Navigation           |
| `flutter_bloc`             | State Management     |
| `dio`                      | API Calls            |
| `firebase_core`            | Firebase Integration |
| `firebase_messaging`       | Push Notifications   |
| `geolocator`               | Location Access      |
| `flutter_face_api`         | Face Recognition     |
| `cunning_document_scanner` | Document Scanning    |
| `razorpay_flutter`         | Payment Gateway      |
| `google_maps_flutter`      | Map Integration      |
| `flutter_native_splash`    | Splash Screen Setup  |

---

## 📁 Assets

- App logos and animations are stored in:

  ```pubspec
  assets/images/
  assets/svgs/
  assets/lotties/
  assets/fonts/
  assets/audio/
  ```

Make sure to update the splash and launcher icons using:

```bash
flutter pub run flutter_launcher_icons
flutter pub run flutter_native_splash:create
```

---