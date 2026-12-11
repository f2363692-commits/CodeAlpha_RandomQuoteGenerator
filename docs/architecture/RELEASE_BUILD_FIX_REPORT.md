# Quotely — Android Release Build Fix Report (Stage 1 Remediation)

- **Date:** 2026-12-11
- **Status:** **RESOLVED** (`flutter build apk --release --no-pub` exited `0`)

---

## 1. Root Cause of Previous Failure

During the initial Acceptance Audit, `flutter build apk --release --no-pub` failed at Gradle task `:share_plus:compileReleaseKotlin` with:

```text
Inconsistent JVM-target compatibility detected for tasks 'compileReleaseJavaWithJavac' (17) and 'compileReleaseKotlin' (1.8).
```

- Project toolchain: Android Gradle Plugin `8.11.1`, Kotlin `2.2.20`, Java `17`.
- The cached `share_plus` plugin subproject configured Kotlin JVM target `1.8` while Java compilation targeted `17`.

---

## 2. Fixes Applied

1. **Unified Java & Kotlin JVM Target to `17` (`android/build.gradle.kts`):**
   - Added a `gradle.projectsEvaluated` hook applying `JavaVersion.VERSION_17` to all `JavaCompile` tasks and `JvmTarget.JVM_17` to all `KotlinCompile` tasks across `allprojects`.
   - Avoids modifying any cached plugin files and eliminates evaluation-order errors (`Cannot run Project.afterEvaluate when the project is already evaluated`).
2. **Modernized App Kotlin DSL & Safe Release Signing (`android/app/build.gradle.kts`):**
   - Replaced deprecated `kotlinOptions` with Kotlin 2.2 `kotlin { compilerOptions { jvmTarget.set(JvmTarget.JVM_17) } }`.
   - Removed debug-key signing from `buildTypes.release`.
   - Added safe `android/key.properties` loader: when `android/key.properties` is provided (outside Git), `signingConfigs.release` signs the APK; when absent, `signingConfig = null` produces an explicitly unsigned release APK (never silently signing a release with debug keys).
   - Added `android/key.properties.example` (template only, zero secrets) and added `/android/key.properties`, `*.jks`, `*.keystore`, and `/backups/` to `.gitignore`.
3. **App Display Name (`android/app/src/main/AndroidManifest.xml`):**
   - Updated `android:label` from `"quotely"` to `"Quotely"`.

---

## 3. Release APK Build & Inspection Verification

- **Command:** `flutter build apk --release --no-pub`
- **Exit Code:** `0` (`68.0s`)
- **Output Artifact:** `build/app/outputs/flutter-apk/app-release.apk` (`56,338,240` bytes / `53.7 MB`)
- **Bundled Assets Verified inside APK:**
  - `assets/flutter_assets/assets/data/quotes_seed.json`
  - `assets/flutter_assets/assets/db/quotely_seed.db`
- **Signing Inspection (`META-INF` check):**
  - `META-INF/*.RSA / *.DSA / *.EC / *.SF`: `[]` (**unsigned release APK**, confirming debug keys were NOT used).
  - No signing keystore or password was created or committed. Once the user approves and provides `android/key.properties` + a release `.jks` keystore, re-running `flutter build apk --release --no-pub` will produce the signed distribution APK.
