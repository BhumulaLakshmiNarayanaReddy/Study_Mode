# Study Mode – Focus & App Blocking App (Android)

Study Mode is an Android focus and app-blocking application built to help you eliminate distractions and stay consistent with your study sessions. Powered by Flutter and native Kotlin background services, it combines custom focus timers, automated recurring schedules, screen time tracking, and real-time app blocking in one clean, reliable interface.

## ✨ Features

- ⏱️ **Focus Timer:** Start custom focus sessions with a live foreground notification.
- 🔒 **Strict Mode:** Prevents ending or pausing sessions early when you need zero distractions.
- 📅 **Automated Focus Schedules:** Set recurring daily or weekly schedules powered by Android `AlarmManager` that trigger automatically on time.
- 🚫 **Real-Time App Blocking:** Instantly detects and blocks distracting apps during active or scheduled sessions using a native Accessibility Service.
- 📊 **Screen Time Tracking:** View detailed daily app usage statistics and launch counts.
- 🎯 **Daily Goals & History:** Set focus targets and review your completed study sessions.
- 🎨 **Clean Material 3 UI:** Smooth, minimal interface with automatic Light and Dark theme support.

## 📥 Download

👉 [Download Study Mode for Android (APK)](https://github.com/BhumulaLakshmiNarayanaReddy/Study_Mode/releases/download/v1.0.0/app-release.apk)

*(Direct download link — always points to the latest release APK.)*

## 🔒 Privacy

Study Mode runs **100% locally** on your device with no cloud storage or external servers. App even works in offline. The Accessibility Service only checks foreground app package names during active focus sessions to enforce app blocking. It does **not** collect, store, or share any personal data, keystrokes, or screen content.

## 🧠 Tech Stack

| Category | Technology | Purpose |
| :--- | :--- | :--- |
| **Frontend** | Flutter (Dart) | Cross-platform UI with Material 3 styling |
| **State Management** | Riverpod | Predictable, reactive app state |
| **Navigation** | GoRouter | Clean declarative and nested routing |
| **Local Database** | Drift (SQLite) | Fast, type-safe local storage for schedules, goals, and history |
| **Native Bridge** | Kotlin (`MethodChannel`) | Communication via `study_mode/native` |
| **Background Services** | `FocusForegroundService` & `BlockingAccessibilityService` | Live session timer and real-time app blocking |
| **Scheduling** | `AlarmManager`, `ScheduleReceiver` & `BootReceiver` | Automated triggers and reboot persistence |
| **Platform** | Android | Target operating system |

## 👀 App Preview

<div align="center">

| Dashboard | Focus Timer | Schedules | App Selection | Screen Time |
| :---: | :---: | :---: | :---: | :---: |
| <img src="assets/dashboard.png" alt="Dashboard" width="160"/> | <img src="assets/focus_timer.png" alt="Focus Timer" width="160"/> | <img src="assets/schedules.png" alt="Schedules" width="160"/> | <img src="assets/app_selection.png" alt="App Selection" width="160"/> | <img src="assets/screen_time.png" alt="Screen Time" width="160"/> |

</div>

## 📌 How to Set Up Study Mode on Your Phone

1. Tap the **Download Study Mode for Android (APK)** link above.
2. Open the downloaded `.apk` file on your Android device and allow **Install from unknown sources** if prompted.
3. Launch **Study Mode** and complete the quick onboarding setup.
4. Grant the required permissions listed below so tracking and blocking work smoothly.

### 🔑 Required Permissions (Prerequisites)

🔹 **Usage Access**  
Allows Study Mode to track your daily screen time and app usage statistics.

🔹 **Accessibility Service (Study Mode Blocking Service)**  
Detects foreground app launches in real time and blocks selected distracting apps during active or scheduled sessions.

🔹 **Notifications**  
Displays the live "Focus Mode On" timer status and session completion alerts.

🔹 **Display Over Other Apps**  
Allows the app to show the blocking screen over restricted applications.

🔹 **Unrestricted Background / Battery Optimization Exemption**  
Recommended (especially on Xiaomi / HyperOS devices) so Android does not kill scheduled alarms or background blocking services.
