package com.quotely.quotely

import android.app.Application
import android.content.Intent
import android.content.IntentFilter
import android.os.Build
import android.util.Log

class QuotelyApplication : Application() {
  private var unlockReceiver: LockScreenQuoteReceiver? = null

  override fun onCreate() {
    super.onCreate()
    registerUnlockReceiver()
  }

  private fun registerUnlockReceiver() {
    if (unlockReceiver != null) return
    val receiver = LockScreenQuoteReceiver()
    val filter = IntentFilter(Intent.ACTION_USER_PRESENT)
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
      registerReceiver(receiver, filter, RECEIVER_EXPORTED)
    } else {
      registerReceiver(receiver, filter)
    }
    unlockReceiver = receiver
    Log.i("QUOTELY_LOCK_OVERLAY", "QuotelyApplication registered dynamic USER_PRESENT receiver (RECEIVER_EXPORTED)")
  }
}
