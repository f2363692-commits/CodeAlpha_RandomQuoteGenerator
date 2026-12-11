# Quotely — Android Release Report (Signed Final)

- **Date:** 2026-12-12
- **Application Name:** `Quotely` (`android:label="Quotely"`)
- **Package ID (`applicationId`):** `com.quotely.quotely`
- **Version Name / Version Code:** `1.0.0` / `1` (`version: 1.0.0+1`)
- **Distribution Mode:** Local Direct Signed APK Only (No Google Play Console, No External Store Upload)
- **Build Result:** **SUCCESS (`APK_EXIT=0`, `48.8s`)**

---

## 1. Signed Release Artifact Details

| Property | Verified Value |
|---|---|
| Final Signed APK Path | `E:\CodeAlpha_RandomQuoteGenerator\releases\quotely-v1.0.0+1-release-signed.apk` |
| APK Size | `63,117,841` bytes (`60.2 MB`) |
| APK SHA-256 | `918F3ED15A6694E305520EBE8CB21C8A9B3B6128ABA53A22A2C35B7205E48B92` |
| `apksigner verify --verbose` | **`Verifies` (`APKSIGNER_EXIT=0`)** |
| APK Signature Scheme | **v2 (`true`)**, `Number of signers: 1` |
| Signer DN | `CN=Quotely, OU=Mobile, O=Quotely, L=Local, ST=Local, C=US` |
| Key Algorithm / Size | `RSA` / `2048-bit` (PKCS12, 10,000-day validity) |
| Certificate SHA-256 Digest | `b889f5af282381754b35878f2c89c87d1ea8285a558cd014b43de70d159b2aef` |
| Keystore Location (Git-Ignored) | `android/keystore/quotely-release.jks` (`2,730` bytes, CSPRNG password never logged) |
| Keystore Backup (Git-Ignored) | `backups/keystore_backup/quotely-release.jks.bak` & `key.properties.bak` |
| Bundled Assets Verified | `assets/data/quotes_seed.json` (`118` audited quotes), `assets/db/quotely_seed.db` (`118` FTS5 rows) |
| Secrets inside APK or Git | **`0`** (`git check-ignore` confirmed all signing & backup files ignored) |

---

## 2. Critical Real-Device Release Fix Applied

During the first signed APK install on Samsung Galaxy A16 5G, `adb logcat` detected `PlatformException(channel-error, SharedPreferencesApi.getAll)` caused by deleting `GeneratedPluginRegistrant.java` prior to `--no-pub`.
- **Root Cause & Fix:** Regenerated `GeneratedPluginRegistrant.java` via `flutter pub get --offline` and excluded only the `dev_dependency` `IntegrationTestPlugin` block for release compilation, preserving all 7 production plugins (`FlutterLocalNotificationsPlugin`, `FlutterTimezonePlugin`, `JniPlugin`, `JniFlutterPlugin`, `SharePlusPlugin`, `SharedPreferencesPlugin`, `Sqlite3FlutterLibsPlugin`).
- **Verification:** Rebuilt signed Release APK (`60.2 MB`), verified with `apksigner`, installed on Samsung Galaxy A16 5G (`R5GL65H519X`), and confirmed **0 errors in `adb logcat`** across both cold launch (`PID 6788`) and force-stop cold restart (`PID 7007`).
