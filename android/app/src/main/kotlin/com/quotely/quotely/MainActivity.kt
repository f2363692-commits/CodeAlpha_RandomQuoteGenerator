package com.quotely.quotely

import android.app.Activity
import android.content.Intent
import android.content.IntentFilter
import android.net.Uri
import android.os.Build
import android.provider.OpenableColumns
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
  private val channelName = "com.quotely.quotely/platform_bridge"
  private val pickFileRequestCode = 9042
  private var pendingFileResult: MethodChannel.Result? = null

  override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
    super.configureFlutterEngine(flutterEngine)
    MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channelName)
      .setMethodCallHandler { call, result ->
        when (call.method) {
          "pickLocalQuoteFile" -> {
            if (pendingFileResult != null) {
              result.error("BUSY", "File picker already active", null)
              return@setMethodCallHandler
            }
            pendingFileResult = result
            val intent = Intent(Intent.ACTION_OPEN_DOCUMENT).apply {
              addCategory(Intent.CATEGORY_OPENABLE)
              type = "*/*"
              putExtra(
                Intent.EXTRA_MIME_TYPES,
                arrayOf("application/json", "text/csv", "text/comma-separated-values", "text/plain"),
              )
            }
            startActivityForResult(intent, pickFileRequestCode)
          }
          "openExternalUrl" -> {
            val url = call.argument<String>("url") ?: ""
            if (url.startsWith("https://") || url.startsWith("http://")) {
              val intent = Intent(Intent.ACTION_VIEW, Uri.parse(url))
              startActivity(intent)
              result.success(true)
            } else {
              result.success(false)
            }
          }
          "canDrawOverlays" -> {
            result.success(android.provider.Settings.canDrawOverlays(this))
          }
          "requestOverlayPermission" -> {
            val intent = Intent(
              android.provider.Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
              Uri.parse("package:$packageName"),
            )
            startActivity(intent)
            result.success(true)
          }
          "syncLockScreenQuoteSettings" -> {
            val enabled = call.argument<Boolean>("enabled") ?: false
            val language = call.argument<String>("language") ?: "en"
            val cooldownMinutes = call.argument<Int>("cooldownMinutes") ?: 0
            val contentType = call.argument<String>("contentType") ?: "all"
            val displayDurationSeconds = call.argument<Int>("displayDurationSeconds") ?: 10
            LockScreenQuoteOverlayLauncher.saveSettings(
              this,
              enabled = enabled,
              language = language,
              cooldownMinutes = cooldownMinutes,
              contentType = contentType,
              displayDurationSeconds = displayDurationSeconds,
            )
            result.success(true)
          }
          "testLockScreenQuoteOverlay" -> {
            val shown = LockScreenQuoteOverlayLauncher.launchIfEligible(this, bypassCooldown = true)
            result.success(shown)
          }
          else -> result.notImplemented()
        }
      }
  }

  @Deprecated("Deprecated in Java")
  override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
    super.onActivityResult(requestCode, resultCode, data)
    if (requestCode == pickFileRequestCode) {
      val callback = pendingFileResult
      pendingFileResult = null
      if (callback == null) return

      if (resultCode != Activity.RESULT_OK || data?.data == null) {
        callback.success(null)
        return
      }
      val uri = data.data!!
      try {
        val name = queryDisplayName(uri) ?: "imported_quotes.json"
        val content = contentResolver.openInputStream(uri)?.bufferedReader(Charsets.UTF_8)?.use {
          it.readText()
        }
        if (content == null) {
          callback.error("READ_FAILED", "Unable to read selected file", null)
        } else {
          callback.success(mapOf("name" to name, "content" to content))
        }
      } catch (e: Exception) {
        callback.error("READ_ERROR", e.message, null)
      }
    }
  }

  private fun queryDisplayName(uri: Uri): String? {
    contentResolver.query(uri, arrayOf(OpenableColumns.DISPLAY_NAME), null, null, null)?.use { cursor ->
      if (cursor.moveToFirst()) {
        val idx = cursor.getColumnIndex(OpenableColumns.DISPLAY_NAME)
        if (idx >= 0) return cursor.getString(idx)
      }
    }
    return uri.lastPathSegment
  }
}
