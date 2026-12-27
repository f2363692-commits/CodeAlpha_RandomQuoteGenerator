package com.quotely.quotely

import android.app.Service
import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.content.Intent
import android.content.res.Configuration
import android.database.sqlite.SQLiteDatabase
import android.graphics.Color
import android.graphics.PixelFormat
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.media.AudioManager
import android.os.Build
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import android.provider.Settings
import android.util.Log
import android.util.TypedValue
import android.view.Gravity
import android.view.View
import android.view.WindowManager
import android.widget.FrameLayout
import android.widget.LinearLayout
import android.widget.ScrollView
import android.widget.TextView
import android.widget.Toast
import java.io.File

/**
 * Displays a centered Quotely card over the screen using `applicationContext`
 * `WindowManager` (`TYPE_APPLICATION_OVERLAY`), avoiding Android 8+ background
 * `startService()` `IllegalStateException` crashes.
 */
object LockScreenOverlayManager {
  private const val tag = "QUOTELY_LOCK_OVERLAY"
  private var windowManager: WindowManager? = null
  private var overlayRoot: View? = null
  private val handler = Handler(Looper.getMainLooper())
  private val autoDismissRunnable = Runnable { dismiss("auto_timeout") }

  fun show(context: Context): Boolean {
    val appCtx = context.applicationContext
    if (!Settings.canDrawOverlays(appCtx)) {
      Log.w(tag, "LockScreenOverlayManager.show aborted: canDrawOverlays=false")
      return false
    }
    if (isInPhoneCall(appCtx)) {
      Log.i(tag, "LockScreenOverlayManager.show aborted: active phone call")
      return false
    }

    val prefs = appCtx.getSharedPreferences("quotely_lock_screen_prefs", Context.MODE_PRIVATE)
    val lang = prefs.getString("language", "en") ?: "en"
    val contentType = prefs.getString("content_type", "all") ?: "all"
    val durationSec = prefs.getInt("display_duration_sec", 10)

    val quote = pickRandomQuote(appCtx, lang, contentType)
    if (quote == null) {
      Log.w(tag, "LockScreenOverlayManager.show aborted: pickRandomQuote returned null")
      return false
    }

    var added = false
    val showRunnable = Runnable {
      added = showOverlayCardOnMain(appCtx, quote, lang, durationSec)
    }
    if (Looper.myLooper() == Looper.getMainLooper()) {
      showRunnable.run()
    } else {
      handler.post(showRunnable)
      added = true
    }
    return added
  }

  fun dismiss(reason: String = "manual") {
    handler.removeCallbacks(autoDismissRunnable)
    overlayRoot?.let { view ->
      try {
        windowManager?.removeViewImmediate(view)
        Log.i(tag, "Overlay dismissed reason=$reason")
      } catch (e: Exception) {
        Log.w(tag, "Overlay dismiss exception: ${e.message}")
      }
      overlayRoot = null
    }
  }

  private fun isInPhoneCall(context: Context): Boolean {
    return try {
      val audio = context.getSystemService(Context.AUDIO_SERVICE) as AudioManager
      audio.mode == AudioManager.MODE_IN_CALL ||
        audio.mode == AudioManager.MODE_IN_COMMUNICATION ||
        audio.mode == AudioManager.MODE_RINGTONE
    } catch (_: Exception) {
      false
    }
  }

  private fun dp(context: Context, value: Int): Int =
    TypedValue.applyDimension(
      TypedValue.COMPLEX_UNIT_DIP,
      value.toFloat(),
      context.resources.displayMetrics,
    ).toInt()

  private fun showOverlayCardOnMain(
    context: Context,
    quote: OverlayQuote,
    lang: String,
    durationSec: Int,
  ): Boolean {
    dismiss("replace_existing")

    val wm = context.getSystemService(Context.WINDOW_SERVICE) as WindowManager
    windowManager = wm

    val isDark =
      (context.resources.configuration.uiMode and Configuration.UI_MODE_NIGHT_MASK) ==
        Configuration.UI_MODE_NIGHT_YES
    val isArabic = lang == "ar"

    val bgCard = if (isDark) Color.parseColor("#F01A1E24") else Color.parseColor("#F7F9F6F0")
    val borderColor = if (isDark) Color.parseColor("#59D6AD60") else Color.parseColor("#59B38642")
    val primaryColor = if (isDark) Color.parseColor("#D6AD60") else Color.parseColor("#1F3A3D")
    val accentColor = if (isDark) Color.parseColor("#6B9E9B") else Color.parseColor("#B38642")
    val textPrimary = if (isDark) Color.parseColor("#F4F1EA") else Color.parseColor("#1B1917")
    val textSecondary = if (isDark) Color.parseColor("#A8A297") else Color.parseColor("#5C564E")

    val scrim = FrameLayout(context).apply {
      setBackgroundColor(Color.parseColor("#A8000000"))
      setPadding(dp(context, 20), dp(context, 24), dp(context, 20), dp(context, 24))
      setOnClickListener { dismiss("scrim_tap") }
    }

    val cardBg = GradientDrawable().apply {
      setColor(bgCard)
      cornerRadius = dp(context, 26).toFloat()
      setStroke(dp(context, 2), borderColor)
    }

    val card = LinearLayout(context).apply {
      orientation = LinearLayout.VERTICAL
      background = cardBg
      elevation = dp(context, 14).toFloat()
      setPadding(dp(context, 22), dp(context, 20), dp(context, 22), dp(context, 18))
      layoutDirection = if (isArabic) View.LAYOUT_DIRECTION_RTL else View.LAYOUT_DIRECTION_LTR
      isClickable = true
    }

    val header = LinearLayout(context).apply {
      orientation = LinearLayout.HORIZONTAL
      gravity = Gravity.CENTER_VERTICAL
    }
    val brand = TextView(context).apply {
      text = "Quotely"
      setTextColor(primaryColor)
      setTextSize(TypedValue.COMPLEX_UNIT_SP, 16f)
      setTypeface(typeface, Typeface.BOLD)
      layoutParams = LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f)
    }
    val closeBtn = TextView(context).apply {
      text = "✕"
      setTextColor(textSecondary)
      setTextSize(TypedValue.COMPLEX_UNIT_SP, 18f)
      setPadding(dp(context, 10), dp(context, 4), dp(context, 10), dp(context, 4))
      setOnClickListener { dismiss("close_button") }
    }
    header.addView(brand)
    header.addView(closeBtn)
    card.addView(header)

    val meta = TextView(context).apply {
      text = "${quote.category} • ${formatAttribution(quote.attributionStatus, isArabic)}"
      setTextColor(accentColor)
      setTextSize(TypedValue.COMPLEX_UNIT_SP, 12f)
      setTypeface(typeface, Typeface.BOLD)
      setPadding(0, dp(context, 8), 0, dp(context, 10))
    }
    card.addView(meta)

    val scroll = ScrollView(context).apply {
      layoutParams = LinearLayout.LayoutParams(
        LinearLayout.LayoutParams.MATCH_PARENT,
        LinearLayout.LayoutParams.WRAP_CONTENT,
      )
    }
    val quoteText = TextView(context).apply {
      text = "“${quote.text}”"
      setTextColor(textPrimary)
      setTextSize(TypedValue.COMPLEX_UNIT_SP, if (quote.text.length > 180) 16f else 19f)
      setLineSpacing(dp(context, 4).toFloat(), 1.15f)
      maxLines = 12
    }
    scroll.addView(quoteText)
    card.addView(scroll)

    val authorView = TextView(context).apply {
      text = "— ${quote.author}"
      setTextColor(textSecondary)
      setTextSize(TypedValue.COMPLEX_UNIT_SP, 14f)
      setTypeface(typeface, Typeface.BOLD)
      setPadding(0, dp(context, 12), 0, dp(context, 14))
    }
    card.addView(authorView)

    val actions = LinearLayout(context).apply {
      orientation = LinearLayout.HORIZONTAL
      gravity = Gravity.CENTER_VERTICAL
    }

    var isFav = quote.isFavorite
    val favBtn = makeActionChip(
      context,
      label = if (isArabic) (if (isFav) "♥ محفوظ" else "♡ مفضلة") else (if (isFav) "♥ Saved" else "♡ Favorite"),
      textColor = primaryColor,
      borderColor = borderColor,
    )
    favBtn.setOnClickListener {
      isFav = toggleFavorite(context, quote.id)
      favBtn.text = if (isArabic) (if (isFav) "♥ محفوظ" else "♡ مفضلة") else (if (isFav) "♥ Saved" else "♡ Favorite")
    }

    val copyBtn = makeActionChip(
      context,
      label = if (isArabic) "نسخ" else "Copy",
      textColor = textPrimary,
      borderColor = borderColor,
    )
    copyBtn.setOnClickListener {
      val cm = context.getSystemService(Context.CLIPBOARD_SERVICE) as ClipboardManager
      cm.setPrimaryClip(ClipData.newPlainText("Quotely", "${quote.text}\n— ${quote.author}"))
      Toast.makeText(
        context,
        if (isArabic) "تم نسخ الاقتباس" else "Quote copied",
        Toast.LENGTH_SHORT,
      ).show()
    }

    val shareBtn = makeActionChip(
      context,
      label = if (isArabic) "مشاركة" else "Share",
      textColor = textPrimary,
      borderColor = borderColor,
    )
    shareBtn.setOnClickListener {
      val shareIntent = Intent(Intent.ACTION_SEND).apply {
        type = "text/plain"
        putExtra(Intent.EXTRA_TEXT, "${quote.text}\n— ${quote.author}")
        addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
      }
      context.startActivity(
        Intent.createChooser(shareIntent, if (isArabic) "مشاركة الاقتباس" else "Share Quote")
          .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK),
      )
      dismiss("share_action")
    }

    actions.addView(favBtn)
    actions.addView(spacerView(context))
    actions.addView(copyBtn)
    actions.addView(spacerView(context))
    actions.addView(shareBtn)
    card.addView(actions)

    val cardParams = FrameLayout.LayoutParams(
      FrameLayout.LayoutParams.MATCH_PARENT,
      FrameLayout.LayoutParams.WRAP_CONTENT,
      Gravity.CENTER,
    )
    scrim.addView(card, cardParams)

    val windowType = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
      WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY
    } else {
      @Suppress("DEPRECATION")
      WindowManager.LayoutParams.TYPE_PHONE
    }

    val params = WindowManager.LayoutParams(
      WindowManager.LayoutParams.MATCH_PARENT,
      WindowManager.LayoutParams.MATCH_PARENT,
      windowType,
      WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,
      PixelFormat.TRANSLUCENT,
    )

    return try {
      wm.addView(scrim, params)
      overlayRoot = scrim
      Log.i(tag, "WindowManager.addView SUCCEEDED quoteId=${quote.id} lang=$lang durationSec=$durationSec")
      if (durationSec > 0) {
        handler.postDelayed(autoDismissRunnable, durationSec * 1000L)
      }
      true
    } catch (e: Exception) {
      Log.e(tag, "WindowManager.addView FAILED: ${e.message}", e)
      false
    }
  }

  private fun spacerView(context: Context): View =
    View(context).apply {
      layoutParams = LinearLayout.LayoutParams(dp(context, 8), 1)
    }

  private fun makeActionChip(
    context: Context,
    label: String,
    textColor: Int,
    borderColor: Int,
  ): TextView {
    val bg = GradientDrawable().apply {
      setColor(Color.TRANSPARENT)
      cornerRadius = dp(context, 999).toFloat()
      setStroke(dp(context, 1), borderColor)
    }
    return TextView(context).apply {
      text = label
      setTextColor(textColor)
      setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f)
      setTypeface(typeface, Typeface.BOLD)
      background = bg
      setPadding(dp(context, 14), dp(context, 8), dp(context, 14), dp(context, 8))
    }
  }

  private fun formatAttribution(status: String, isArabic: Boolean): String {
    return when (status.lowercase()) {
      "verified", "verified_primary", "verified_secondary" ->
        if (isArabic) "موثّق" else "Verified"
      "unverified" ->
        if (isArabic) "غير موثّق النسبة" else "Unverified"
      else ->
        if (isArabic) "منسوب" else "Attributed"
    }
  }

  private data class OverlayQuote(
    val id: Int,
    val text: String,
    val author: String,
    val category: String,
    val attributionStatus: String,
    val isFavorite: Boolean,
  )

  private fun pickRandomQuote(
    context: Context,
    language: String,
    contentType: String,
  ): OverlayQuote? {
    val dbFile = File(context.filesDir.parentFile, "app_flutter/quotely.db")
    Log.i(tag, "pickRandomQuote dbPath=${dbFile.absolutePath} exists=${dbFile.exists()}")
    if (!dbFile.exists()) return null

    var db: SQLiteDatabase? = null
    return try {
      db = SQLiteDatabase.openDatabase(dbFile.absolutePath, null, SQLiteDatabase.OPEN_READONLY)
      val langClause = when (language) {
        "ar" -> "(q.original_language = 'ar' OR length(trim(coalesce(q.arabic_translation, ''))) > 0)"
        "hi" -> "(q.original_language = 'hi' OR length(trim(coalesce(q.hindi_text, ''))) > 0)"
        else -> "(q.original_language = 'en' OR length(trim(coalesce(q.english_translation, ''))) > 0)"
      }
      val filterClause = when (contentType) {
        "verified_only" -> "AND q.attribution_status = 'verified'"
        "editorial_only" -> "AND q.origin = 'editorial'"
        else -> ""
      }
      val sql = """
        SELECT
          q.id,
          CASE
            WHEN ? = 'ar' THEN COALESCE(NULLIF(trim(q.arabic_translation), ''), q.original_text)
            WHEN ? = 'hi' THEN COALESCE(NULLIF(trim(q.hindi_text), ''), q.original_text)
            ELSE COALESCE(NULLIF(trim(q.english_translation), ''), q.original_text)
          END AS display_text,
          CASE
            WHEN ? = 'ar' THEN a.name_ar
            WHEN ? = 'hi' THEN COALESCE(NULLIF(trim(a.name_hi), ''), a.name_en)
            ELSE a.name_en
          END AS author_name,
          CASE
            WHEN ? = 'ar' THEN c.name_ar
            WHEN ? = 'hi' THEN COALESCE(NULLIF(trim(c.name_hi), ''), c.name_en)
            ELSE c.name_en
          END AS cat_name,
          q.attribution_status,
          EXISTS(SELECT 1 FROM favorites f WHERE f.quote_id = q.id) AS is_fav
        FROM quotes q
        JOIN authors a ON a.id = q.author_id
        JOIN categories c ON c.id = q.category_id
        WHERE $langClause $filterClause
        ORDER BY RANDOM()
        LIMIT 1
      """.trimIndent()

      db.rawQuery(sql, arrayOf(language, language, language, language, language, language)).use { cur ->
        if (cur.moveToFirst()) {
          val id = cur.getInt(0)
          val text = cur.getString(1)?.trim() ?: ""
          val author = cur.getString(2)?.trim() ?: "Quotely"
          val cat = cur.getString(3)?.trim() ?: "Wisdom"
          val status = cur.getString(4)?.trim() ?: "attributed"
          val fav = cur.getInt(5) == 1
          Log.i(tag, "pickRandomQuote selected id=$id author=$author")
          if (text.isNotEmpty()) OverlayQuote(id, text, author, cat, status, fav) else null
        } else {
          null
        }
      }
    } catch (e: Exception) {
      Log.e(tag, "pickRandomQuote error: ${e.message}", e)
      null
    } finally {
      db?.close()
    }
  }

  private fun toggleFavorite(context: Context, quoteId: Int): Boolean {
    val dbFile = File(context.filesDir.parentFile, "app_flutter/quotely.db")
    if (!dbFile.exists()) return false
    var db: SQLiteDatabase? = null
    return try {
      db = SQLiteDatabase.openDatabase(dbFile.absolutePath, null, SQLiteDatabase.OPEN_READWRITE)
      val exists = db.rawQuery("SELECT 1 FROM favorites WHERE quote_id = ? LIMIT 1", arrayOf(quoteId.toString())).use {
        it.moveToFirst()
      }
      if (exists) {
        db.delete("favorites", "quote_id = ?", arrayOf(quoteId.toString()))
        false
      } else {
        db.execSQL("INSERT OR IGNORE INTO favorites (quote_id) VALUES (?)", arrayOf(quoteId))
        true
      }
    } catch (_: Exception) {
      false
    } finally {
      db?.close()
    }
  }
}

class LockScreenOverlayService : Service() {
  override fun onBind(intent: Intent?): IBinder? = null

  override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
    LockScreenOverlayManager.show(applicationContext)
    stopSelf()
    return START_NOT_STICKY
  }
}
