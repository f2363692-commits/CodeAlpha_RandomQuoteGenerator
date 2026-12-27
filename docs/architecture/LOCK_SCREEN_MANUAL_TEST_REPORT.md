# Quotely — Lock Screen Quote Manual Test Report (`R5CWC4KJJ2F`)

**Date:** 2026-12-12  
**Device:** `R5CWC4KJJ2F` (`SM_S928B`, Samsung Galaxy S24 Ultra)  
**Package:** `com.quotely.quotely`

## Pre-Check Findings via ADB (`dumpsys`)
- **Notification Permission State (`dumpsys notification --noredact`):**  
  `AppSettings: com.quotely.quotely (10798) importance=NONE userSet=false` — Android 13+ notification permission has not been granted yet on `R5CWC4KJJ2F`.
- **Keyguard State (`dumpsys window`):**  
  `deviceHasKeyguard=true` (`KeyguardBiometricToastView`) — Device uses biometric/PIN keyguard, requiring physical user unlock.

## Manual Test Matrix (Cases 1–10)

| # | Test Case | Status | Observed Evidence / Reason |
|---|---|---|---|
| 1 | Enable Lock Screen Quote in App Settings | `BLOCKED` | Requires physical tap in Quotely Settings + granting `POST_NOTIFICATIONS` (`importance` is currently `NONE`). |
| 2 | Lock and manually unlock device | `BLOCKED` | Biometric/PIN keyguard requires physical user unlock. |
| 3 | Verify quote notification appears on unlock | `BLOCKED` | Waiting for Cases 1 & 2. |
| 4 | Verify quote text & author in notification | `BLOCKED` | Waiting for Cases 1 & 2. |
| 5 | Repeat unlock & verify Cooldown | `BLOCKED` | Waiting for Cases 1 & 2. |
| 6 | Change quote language & re-test | `BLOCKED` | Waiting for Cases 1 & 2. |
| 7 | App in background -> lock & unlock | `BLOCKED` | Waiting for Cases 1 & 2. |
| 8 | App closed normally -> lock & unlock | `BLOCKED` | Waiting for Cases 1 & 2. |
| 9 | Reboot phone & re-test | `BLOCKED` | Waiting for Cases 1 & 2. |
| 10 | Disable feature -> verify no notification | `BLOCKED` | Waiting for Cases 1 & 2. |
