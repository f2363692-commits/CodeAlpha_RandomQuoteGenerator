package com.quotely.quotely

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.provider.Settings
import android.util.Log

class LockScreenQuoteReceiver : BroadcastReceiver() {
  override fun onReceive(context: Context, intent: Intent?) {
    Log.i("QUOTELY_LOCK_OVERLAY", "onReceive action=${intent?.action}")
    if (intent?.action == Intent.ACTION_USER_PRESENT) {
      LockScreenQuoteOverlayLauncher.launchIfEligible(context, bypassCooldown = false)
    }
  }
}

object LockScreenQuoteOverlayLauncher {
  private const val tag = "QUOTELY_LOCK_OVERLAY"
  private const val prefsName = "quotely_lock_screen_prefs"

  fun saveSettings(
    context: Context,
    enabled: Boolean,
    language: String,
    cooldownMinutes: Int,
    contentType: String,
    displayDurationSeconds: Int,
  ) {
    context.getSharedPreferences(prefsName, Context.MODE_PRIVATE)
      .edit()
      .putBoolean("enabled", enabled)
      .putString("language", language)
      .putInt("cooldown_minutes", cooldownMinutes)
      .putString("content_type", contentType)
      .putInt("display_duration_sec", displayDurationSeconds)
      .apply()
    Log.i(
      tag,
      "saveSettings enabled=$enabled lang=$language cooldownMin=$cooldownMinutes contentType=$contentType durationSec=$displayDurationSeconds",
    )
  }

  fun launchIfEligible(context: Context, bypassCooldown: Boolean): Boolean {
    val appCtx = context.applicationContext
    val prefs = appCtx.getSharedPreferences(prefsName, Context.MODE_PRIVATE)
    val enabled = prefs.getBoolean("enabled", false)
    val canDraw = Settings.canDrawOverlays(appCtx)
    val nowMs = System.currentTimeMillis()
    val cooldownMin = prefs.getInt("cooldown_minutes", 0).coerceAtLeast(0)
    val lastShownMs = prefs.getLong("last_shown_ms", 0L)
    val elapsedMs = nowMs - lastShownMs

    Log.i(
      tag,
      "launchIfEligible bypassCooldown=$bypassCooldown enabled=$enabled canDrawOverlays=$canDraw elapsedSec=${elapsedMs / 1000} cooldownMin=$cooldownMin",
    )

    if (!enabled && !bypassCooldown) {
      Log.i(tag, "Skipped: feature disabled")
      return false
    }
    if (!canDraw) {
      Log.w(tag, "Skipped: SYSTEM_ALERT_WINDOW not granted")
      return false
    }
    if (!bypassCooldown && cooldownMin > 0 && elapsedMs < cooldownMin * 60_000L) {
      Log.i(tag, "Skipped: cooldown active (${elapsedMs / 1000}s < ${cooldownMin * 60}s)")
      return false
    }

    val shown = LockScreenOverlayManager.show(appCtx)
    if (shown && !bypassCooldown) {
      prefs.edit().putLong("last_shown_ms", nowMs).apply()
    }
    return shown
  }
}
