# Quotely — Android Release Report

- **Date:** 2026-12-12
- **Application Name:** `Quotely` (`android:label="Quotely"`)
- **Package ID (`applicationId`):** `com.quotely.quotely`
- **Version Name / Version Code:** `1.0.0` / `1` (`version: 1.0.0+1`)
- **Build Command:** `flutter build apk --release --no-pub`
- **Build Result:** **SUCCESS (`APK_EXIT=0`, `72.1s`)**

---

## 1. Release Artifact Details

| Property | Value |
|---|---|
| Final Artifact Path (Unsigned) | `E:\CodeAlpha_RandomQuoteGenerator\releases\quotely-v1.0.0+1-release-unsigned.apk` |
| APK Size | `62,961,977` bytes (`60.0 MB`) |
| SHA-256 | `BD67110718B95BAC1CCAFFA1BED6BF5B14666412370C16EBD167C2C02A44122F` |
| Bundled Assets Verified | `assets/flutter_assets/assets/data/quotes_seed.json`, `assets/flutter_assets/assets/db/quotely_seed.db` |
| Secrets / Keystores in APK | `0` (`[]`) |
| `apksigner verify --verbose` | `DOES NOT VERIFY` (`ERROR: Missing META-INF/MANIFEST.MF`) — **Confirmed Unsigned (Zero Debug Signing Used)** |

---

## 2. Gradle, Permissions & Signing Configuration

- **JVM Target Unification:** `gradle.projectsEvaluated` in `android/build.gradle.kts` enforces Java `17` and Kotlin `JvmTarget.JVM_17` across all subprojects (`:app`, `:share_plus`, `:flutter_local_notifications`, `:flutter_timezone`, `:sqlite3_flutter_libs`).
- **Desugaring:** `isCoreLibraryDesugaringEnabled = true` with `com.android.tools:desugar_jdk_libs:2.1.4` for `flutter_local_notifications`.
- **Android Manifest Permissions:** Strictly minimal — `POST_NOTIFICATIONS` (Android 13+ optional daily reminder) and `RECEIVE_BOOT_COMPLETED` (rescheduling after reboot). No `INTERNET` permission, no camera/location/contacts/storage permissions.
- **Release Signing Governance:**
  - `android/app/build.gradle.kts` reads `android/key.properties` when present; does **NOT** fall back to debug keys.
  - Interactive keystore generator script provided at `tool/create_release_keystore.ps1` (uses `Read-Host -AsSecureString`; keeps `.jks` and `key.properties` strictly outside Git via `.gitignore`).
  - **Action Required from User:** Run `.\tool\create_release_keystore.ps1` locally to enter your private keystore password, then rebuild `flutter build apk --release --no-pub` and verify with `apksigner verify --verbose`.
