import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quotely/core/localization/l10n/app_localizations.dart';
import 'package:quotely/core/theme/quotely_tokens.dart';
import 'package:quotely/core/widgets/quotely_shared_widgets.dart';
import 'package:quotely/features/notifications/presentation/lock_screen_quote_provider.dart';
import 'package:quotely/features/notifications/presentation/notification_providers.dart';
import 'package:quotely/features/quotes/acquisition/quote_sync_provider.dart';
import 'package:quotely/features/quotes/presentation/local_import_screen.dart';
import 'package:quotely/features/settings/domain/app_settings.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';

/// Complete Settings screen covering Language, Theme, Display Mode,
/// Daily Local Notifications, About, and Privacy information (SRS FR-12).
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  String _formatTime(BuildContext context, int hour, int minute) {
    final tod = TimeOfDay(hour: hour, minute: minute);
    return tod.format(context);
  }

  void _showUnlockCardPreview(BuildContext context, bool isArabic) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Quotely',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () => Navigator.pop(ctx),
                  ),
                ],
              ),
              Text(
                isArabic ? 'الحكمة • موثّق' : 'Wisdom • Verified',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: scheme.secondary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                isArabic
                    ? '«ما رأيت أعظم فتنة من مقاربة الفتنة، وقل أن يقاربها إلا من يقع فيها.»'
                    : '“Science knows no country, because knowledge belongs to humanity.”',
                style: theme.textTheme.titleMedium?.copyWith(height: 1.5),
              ),
              const SizedBox(height: 12),
              Text(
                isArabic ? '— ابن الجوزي' : '— Louis Pasteur',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                children: [
                  OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.favorite_border_rounded, size: 16),
                    label: Text(isArabic ? 'مفضلة' : 'Favorite'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.copy_rounded, size: 16),
                    label: Text(isArabic ? 'نسخ' : 'Copy'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.share_outlined, size: 16),
                    label: Text(isArabic ? 'مشاركة' : 'Share'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final settings = ref.watch(appSettingsProvider);
    final notif = ref.watch(notificationSettingsProvider);
    final lockScreen = ref.watch(lockScreenQuoteProvider);
    final syncState = ref.watch(quoteSyncProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
              children: [
                // 1. Language
                _SectionHeader(title: l10n.languageLabel),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: SegmentedButton<String>(
                      segments: [
                        ButtonSegment(
                          value: 'en',
                          label: Text(l10n.switchToEnglish),
                        ),
                        ButtonSegment(
                          value: 'ar',
                          label: Text(l10n.switchToArabic),
                        ),
                      ],
                      selected: {settings.languageCode},
                      onSelectionChanged: (sel) {
                        ref
                            .read(appSettingsProvider.notifier)
                            .setLanguage(sel.first);
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 18),

                // 2. Theme
                _SectionHeader(title: l10n.themeSectionTitle),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: SegmentedButton<ThemeMode>(
                      segments: [
                        ButtonSegment(
                          value: ThemeMode.light,
                          icon: const Icon(Icons.light_mode_outlined, size: 18),
                          label: Text(l10n.themeLight),
                        ),
                        ButtonSegment(
                          value: ThemeMode.dark,
                          icon: const Icon(Icons.dark_mode_outlined, size: 18),
                          label: Text(l10n.themeDark),
                        ),
                        ButtonSegment(
                          value: ThemeMode.system,
                          icon: const Icon(
                            Icons.brightness_auto_outlined,
                            size: 18,
                          ),
                          label: Text(l10n.themeSystem),
                        ),
                      ],
                      selected: {settings.themeMode},
                      onSelectionChanged: (sel) {
                        ref
                            .read(appSettingsProvider.notifier)
                            .setThemeMode(sel.first);
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 18),

                // 3. Quotation Display Mode
                _SectionHeader(title: l10n.displayModeLabel),
                Card(
                  child: RadioGroup<QuoteDisplayMode>(
                    groupValue: settings.displayMode,
                    onChanged: (mode) {
                      if (mode != null) {
                        ref
                            .read(appSettingsProvider.notifier)
                            .setDisplayMode(mode);
                      }
                    },
                    child: Column(
                      children: [
                        RadioListTile<QuoteDisplayMode>(
                          title: Text(l10n.displayModeSelectedLanguage),
                          value: QuoteDisplayMode.selectedLanguageOnly,
                        ),
                        RadioListTile<QuoteDisplayMode>(
                          title: Text(l10n.displayModeTranslationOnly),
                          value: QuoteDisplayMode.translationOnly,
                        ),
                        RadioListTile<QuoteDisplayMode>(
                          title: Text(l10n.displayModeOriginalAndTranslation),
                          value: QuoteDisplayMode.originalAndTranslation,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 18),

                // 4. Daily Local Notifications
                _SectionHeader(title: l10n.notificationsSectionTitle),
                Card(
                  child: Column(
                    children: [
                      SwitchListTile(
                        key: const Key('daily_notification_switch'),
                        title: Text(l10n.dailyNotificationToggleTitle),
                        subtitle: Text(l10n.dailyNotificationToggleSubtitle),
                        value: notif.enabled,
                        onChanged: (value) async {
                          final ok = await ref
                              .read(notificationSettingsProvider.notifier)
                              .setEnabled(
                                value,
                                languageCode: settings.languageCode,
                              );
                          if (!context.mounted) return;
                          if (value && !ok) {
                            ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(
                                SnackBar(
                                  content: Text(
                                    l10n.notificationPermissionDenied,
                                  ),
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                          }
                        },
                      ),
                      Divider(
                        height: 1,
                        color: scheme.outline.withValues(alpha: 0.6),
                      ),
                      ListTile(
                        key: const Key('daily_notification_time_tile'),
                        leading: const Icon(Icons.schedule_rounded),
                        title: Text(l10n.dailyNotificationTimeLabel),
                        trailing: Text(
                          _formatTime(context, notif.hour, notif.minute),
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: scheme.primary,
                          ),
                        ),
                        onTap: () async {
                          final picked = await showTimePicker(
                            context: context,
                            initialTime: TimeOfDay(
                              hour: notif.hour,
                              minute: notif.minute,
                            ),
                          );
                          if (picked != null) {
                            await ref
                                .read(notificationSettingsProvider.notifier)
                                .setTime(
                                  hour: picked.hour,
                                  minute: picked.minute,
                                  languageCode: settings.languageCode,
                                );
                          }
                        },
                      ),
                      Divider(
                        height: 1,
                        color: scheme.outline.withValues(alpha: 0.6),
                      ),
                      ListTile(
                        key: const Key('daily_notification_test_tile'),
                        leading: const Icon(
                          Icons.notifications_active_outlined,
                        ),
                        title: Text(
                          settings.isArabic
                              ? 'إرسال إشعار تجريبي'
                              : 'Send Test Notification',
                        ),
                        subtitle: Text(
                          notif.enabled
                              ? (settings.isArabic
                                    ? 'مجدول يومياً الساعة ${_formatTime(context, notif.hour, notif.minute)}'
                                    : 'Scheduled daily at ${_formatTime(context, notif.hour, notif.minute)}')
                              : (settings.isArabic
                                    ? 'الإشعار اليومي متوقف حالياً'
                                    : 'Daily reminder is currently off'),
                        ),
                        onTap: () async {
                          final sent = await ref
                              .read(notificationSettingsProvider.notifier)
                              .sendTestNotification(
                                languageCode: settings.languageCode,
                              );
                          if (!context.mounted) return;
                          ScaffoldMessenger.of(context)
                            ..hideCurrentSnackBar()
                            ..showSnackBar(
                              SnackBar(
                                content: Text(
                                  sent
                                      ? (settings.isArabic
                                            ? 'تم إرسال الإشعار التجريبي'
                                            : 'Test notification sent')
                                      : l10n.notificationPermissionDenied,
                                ),
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),

                // 5. Lock Screen Quote (Centered Overlay Card on Unlock)
                _SectionHeader(
                  title: settings.isArabic
                      ? 'نافذة الاقتباس عند فتح القفل'
                      : 'Lock Screen Quote Card',
                ),
                Card(
                  child: Column(
                    children: [
                      SwitchListTile(
                        key: const Key('lock_screen_quote_switch'),
                        secondary: const Icon(Icons.lock_open_rounded),
                        title: Text(
                          settings.isArabic
                              ? 'تفعيل بطاقة شاشة القفل'
                              : 'Enable Unlock Quote Card',
                        ),
                        subtitle: Text(
                          settings.isArabic
                              ? 'عرض بطاقة اقتباس في منتصف الشاشة بعد فتح القفل (يتطلب إذن الظهور فوق التطبيقات)'
                              : 'Centered quote card after unlocking device (requires Display over other apps permission)',
                        ),
                        value: lockScreen.enabled,
                        onChanged: (val) async {
                          final ok = await ref
                              .read(lockScreenQuoteProvider.notifier)
                              .setEnabled(val);
                          if (!ok && context.mounted) {
                            ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(
                                SnackBar(
                                  content: Text(
                                    settings.isArabic
                                        ? 'يرجى منح إذن "الظهور فوق التطبيقات الأخرى" أولًا'
                                        : 'Please grant "Display over other apps" permission first',
                                  ),
                                  action: SnackBarAction(
                                    label: settings.isArabic
                                        ? 'منح الإذن'
                                        : 'Grant',
                                    onPressed: () {
                                      ref
                                          .read(
                                            lockScreenQuoteProvider.notifier,
                                          )
                                          .requestOverlayPermission();
                                    },
                                  ),
                                ),
                              );
                          }
                        },
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(Icons.layers_outlined),
                        title: Text(
                          settings.isArabic
                              ? 'إذن الظهور فوق التطبيقات'
                              : 'Overlay Permission',
                        ),
                        subtitle: Text(
                          settings.isArabic
                              ? 'اختياري — يُطلب فقط لعرض البطاقة بعد فتح القفل'
                              : 'Optional — needed only for post-unlock overlay card',
                        ),
                        trailing: const Icon(
                          Icons.open_in_new_rounded,
                          size: 18,
                        ),
                        onTap: () {
                          ref
                              .read(lockScreenQuoteProvider.notifier)
                              .requestOverlayPermission();
                        },
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(Icons.translate_rounded),
                        title: Text(
                          settings.isArabic ? 'لغة الاقتباس' : 'Quote Language',
                        ),
                        trailing: DropdownButton<String>(
                          value: lockScreen.language,
                          underline: const SizedBox.shrink(),
                          onChanged: (v) {
                            if (v != null) {
                              ref
                                  .read(lockScreenQuoteProvider.notifier)
                                  .setLanguage(v);
                            }
                          },
                          items: [
                            DropdownMenuItem(
                              value: 'app',
                              child: Text(
                                settings.isArabic
                                    ? 'لغة التطبيق'
                                    : 'App Language',
                              ),
                            ),
                            const DropdownMenuItem(
                              value: 'ar',
                              child: Text('العربية'),
                            ),
                            const DropdownMenuItem(
                              value: 'en',
                              child: Text('English'),
                            ),
                            const DropdownMenuItem(
                              value: 'hi',
                              child: Text('हिन्दी'),
                            ),
                          ],
                        ),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(Icons.visibility_outlined),
                        title: Text(
                          settings.isArabic
                              ? 'مدة ظهور البطاقة'
                              : 'Display Duration',
                        ),
                        trailing: DropdownButton<int>(
                          value: lockScreen.displayDurationSeconds,
                          underline: const SizedBox.shrink(),
                          onChanged: (v) {
                            if (v != null) {
                              ref
                                  .read(lockScreenQuoteProvider.notifier)
                                  .setDisplayDurationSeconds(v);
                            }
                          },
                          items: [
                            DropdownMenuItem(
                              value: 5,
                              child: Text(
                                settings.isArabic ? '5 ثوانٍ' : '5 sec',
                              ),
                            ),
                            DropdownMenuItem(
                              value: 10,
                              child: Text(
                                settings.isArabic ? '10 ثوانٍ' : '10 sec',
                              ),
                            ),
                            DropdownMenuItem(
                              value: 15,
                              child: Text(
                                settings.isArabic ? '15 ثانية' : '15 sec',
                              ),
                            ),
                            DropdownMenuItem(
                              value: 0,
                              child: Text(
                                settings.isArabic
                                    ? 'إغلاق يدوي'
                                    : 'Manual close',
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(Icons.timer_outlined),
                        title: Text(
                          settings.isArabic
                              ? 'فترة التهدئة'
                              : 'Cooldown Period',
                        ),
                        trailing: DropdownButton<int>(
                          value: lockScreen.cooldownMinutes,
                          underline: const SizedBox.shrink(),
                          onChanged: (v) {
                            if (v != null) {
                              ref
                                  .read(lockScreenQuoteProvider.notifier)
                                  .setCooldownMinutes(v);
                            }
                          },
                          items: [
                            DropdownMenuItem(
                              value: 0,
                              child: Text(
                                settings.isArabic
                                    ? 'كل مرة (دون تهدئة)'
                                    : 'Every unlock',
                              ),
                            ),
                            DropdownMenuItem(
                              value: 1,
                              child: Text(
                                settings.isArabic ? 'دقيقة واحدة' : '1 min',
                              ),
                            ),
                            DropdownMenuItem(
                              value: 5,
                              child: Text(
                                settings.isArabic ? '5 دقائق' : '5 min',
                              ),
                            ),
                            DropdownMenuItem(
                              value: 15,
                              child: Text(
                                settings.isArabic ? '15 دقيقة' : '15 min',
                              ),
                            ),
                            DropdownMenuItem(
                              value: 30,
                              child: Text(
                                settings.isArabic ? '30 دقيقة' : '30 min',
                              ),
                            ),
                            DropdownMenuItem(
                              value: 60,
                              child: Text(
                                settings.isArabic ? 'ساعة واحدة' : '1 hour',
                              ),
                            ),
                            DropdownMenuItem(
                              value: 180,
                              child: Text(
                                settings.isArabic ? '3 ساعات' : '3 hours',
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(Icons.verified_outlined),
                        title: Text(
                          settings.isArabic ? 'نوع المحتوى' : 'Content Type',
                        ),
                        trailing: DropdownButton<String>(
                          value: lockScreen.contentType,
                          underline: const SizedBox.shrink(),
                          onChanged: (v) {
                            if (v != null) {
                              ref
                                  .read(lockScreenQuoteProvider.notifier)
                                  .setContentType(v);
                            }
                          },
                          items: [
                            DropdownMenuItem(
                              value: 'all',
                              child: Text(
                                settings.isArabic ? 'الكل' : 'All Quotes',
                              ),
                            ),
                            DropdownMenuItem(
                              value: 'verified_only',
                              child: Text(
                                settings.isArabic
                                    ? 'الموثق فقط'
                                    : 'Verified Only',
                              ),
                            ),
                            DropdownMenuItem(
                              value: 'editorial_only',
                              child: Text(
                                settings.isArabic
                                    ? 'التحريري فقط'
                                    : 'Editorial Only',
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        key: const Key('lock_screen_quote_preview_tile'),
                        leading: const Icon(Icons.preview_outlined),
                        title: Text(
                          settings.isArabic
                              ? 'معاينة شكل البطاقة'
                              : 'Preview Centered Card',
                        ),
                        onTap: () =>
                            _showUnlockCardPreview(context, settings.isArabic),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        key: const Key('lock_screen_quote_test_tile'),
                        leading: const Icon(Icons.open_in_full_rounded),
                        title: Text(
                          settings.isArabic
                              ? 'اختبار البطاقة المنبثقة الآن'
                              : 'Test Live Overlay Card',
                        ),
                        onTap: () async {
                          final sent = await ref
                              .read(lockScreenQuoteProvider.notifier)
                              .sendTestOverlay();
                          if (!sent && context.mounted) {
                            ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(
                                SnackBar(
                                  content: Text(
                                    settings.isArabic
                                        ? 'يرجى منح إذن الظهور فوق التطبيقات أولًا'
                                        : 'Overlay permission is required for live overlay test',
                                  ),
                                  action: SnackBarAction(
                                    label: settings.isArabic
                                        ? 'منح الإذن'
                                        : 'Grant',
                                    onPressed: () {
                                      ref
                                          .read(
                                            lockScreenQuoteProvider.notifier,
                                          )
                                          .requestOverlayPermission();
                                    },
                                  ),
                                ),
                              );
                          }
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),

                // 6. Optional Online Quote Sync (Hybrid)
                _SectionHeader(
                  title: settings.isArabic
                      ? 'مصادر الاقتباسات (هجين)'
                      : 'Hybrid Quote Sources',
                ),
                Card(
                  child: ListTile(
                    key: const Key('hybrid_quote_sync_tile'),
                    leading: syncState.isSyncing
                        ? const SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.cloud_download_outlined),
                    title: Text(
                      settings.isArabic
                          ? 'مزامنة اقتباسات جديدة عبر الإنترنت'
                          : 'Sync New Online Quotes',
                    ),
                    subtitle: Text(
                      syncState.lastResult != null
                          ? (settings.isArabic
                                ? 'تمت إضافة ${syncState.lastResult!.insertedCount} اقتباس جديد محلياً'
                                : 'Added ${syncState.lastResult!.insertedCount} new quotes to offline cache')
                          : (settings.isArabic
                                ? 'اختياري: جلب اقتباسات إضافية وتخزينها محلياً'
                                : 'Optional: fetch & cache quotes from DummyJSON, Stoic, FavQs & Hindi APIs'),
                    ),
                    onTap: syncState.isSyncing
                        ? null
                        : () async {
                            final res = await ref
                                .read(quoteSyncProvider.notifier)
                                .syncNow();
                            if (!context.mounted) return;
                            final msg = res.hasAnySuccess
                                ? (settings.isArabic
                                      ? 'تمت مزامنة ${res.insertedCount} اقتباس جديد (${res.succeededSources.length} مصادر)'
                                      : 'Synced ${res.insertedCount} new quotes from ${res.succeededSources.length} sources')
                                : (settings.isArabic
                                      ? 'تعذر الاتصال؛ يستمر التطبيق بالعمل دون إنترنت'
                                      : 'Offline or unavailable; offline library continues working');
                            ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(
                                SnackBar(
                                  content: Text(msg),
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                          },
                  ),
                ),
                const SizedBox(height: 8),
                Card(
                  child: ListTile(
                    key: const Key('local_quote_import_tile'),
                    leading: const Icon(Icons.upload_file_outlined),
                    title: Text(
                      settings.isArabic
                          ? 'استيراد ملف JSON أو CSV محلي'
                          : 'Import Local JSON / CSV File',
                    ),
                    subtitle: Text(
                      settings.isArabic
                          ? 'معاينة، فحص التكرارات، ونسخ احتياطي قبل الحفظ'
                          : 'Preview, validate, deduplicate & auto-backup',
                    ),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const LocalImportScreen(),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 18),

                // 6. About & Privacy
                _SectionHeader(title: l10n.aboutSectionTitle),
                QuotelyEditorialCard(
                  accentColor: context.qColors.secondary,
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              color: scheme.primary.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.auto_stories_rounded,
                              color: scheme.primary,
                              size: 22,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.appTitle,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    color: scheme.primary,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                Text(
                                  settings.isArabic
                                      ? 'الإصدار 1.0.0 • يعمل دون اتصال'
                                      : 'v1.0.0 • Offline-First Library',
                                  style: theme.textTheme.labelMedium?.copyWith(
                                    color: context.qColors.secondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        l10n.aboutAppDescription,
                        style: theme.textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 14),
                      Divider(color: context.qColors.border, height: 1),
                      const SizedBox(height: 12),
                      Text(
                        l10n.privacyTitle,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        l10n.privacyDescription,
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 4, right: 4),
      child: Text(
        title,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
          color: Theme.of(context).colorScheme.secondary,
        ),
      ),
    );
  }
}
