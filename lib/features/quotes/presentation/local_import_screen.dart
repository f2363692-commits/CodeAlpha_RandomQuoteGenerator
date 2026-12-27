import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quotely/core/database/database_providers.dart';
import 'package:quotely/core/platform/platform_bridge.dart';
import 'package:quotely/features/quotes/acquisition/local_quote_import_service.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';

/// Local JSON/CSV quote import screen with file picking, structural preview,
/// duplicate detection, rejected-row diagnostics, and pre-import SQLite backup.
class LocalImportScreen extends ConsumerStatefulWidget {
  const LocalImportScreen({super.key});

  @override
  ConsumerState<LocalImportScreen> createState() => _LocalImportScreenState();
}

class _LocalImportScreenState extends ConsumerState<LocalImportScreen> {
  LocalImportPreview? _preview;
  LocalImportCommitResult? _commitResult;
  String? _error;
  bool _busy = false;

  Future<void> _pickFile() async {
    setState(() {
      _busy = true;
      _error = null;
      _commitResult = null;
    });
    try {
      final picked = await PlatformBridge.pickLocalQuoteFile();
      if (picked == null) {
        if (mounted) setState(() => _busy = false);
        return;
      }
      await _runPreview(picked.name, picked.content);
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString();
          _busy = false;
        });
      }
    }
  }

  Future<void> _pasteContent(bool isArabic) async {
    final nameCtrl = TextEditingController(text: 'custom_quotes.csv');
    final bodyCtrl = TextEditingController();
    final submitted = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(isArabic ? 'لصق محتوى JSON أو CSV' : 'Paste JSON or CSV'),
        content: SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: InputDecoration(
                  labelText: isArabic
                      ? 'اسم الملف (.json أو .csv)'
                      : 'File name (.json or .csv)',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: bodyCtrl,
                maxLines: 6,
                decoration: InputDecoration(
                  hintText:
                      'text,language,author,source_name\n"Wisdom begins in wonder.",en,Socrates,Plato Theaetetus',
                  border: const OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(isArabic ? 'إلغاء' : 'Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(isArabic ? 'معاينة' : 'Preview'),
          ),
        ],
      ),
    );
    if (submitted == true && mounted) {
      setState(() {
        _busy = true;
        _error = null;
        _commitResult = null;
      });
      await _runPreview(nameCtrl.text.trim(), bodyCtrl.text);
    }
  }

  Future<void> _runPreview(String fileName, String content) async {
    try {
      final service = LocalQuoteImportService(ref.read(appDatabaseProvider));
      final preview = await service.previewContent(
        fileName: fileName,
        content: content,
      );
      if (mounted) {
        setState(() {
          _preview = preview;
          _busy = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString();
          _busy = false;
        });
      }
    }
  }

  Future<void> _commitImport() async {
    final preview = _preview;
    if (preview == null || preview.eligibleCount == 0) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final service = LocalQuoteImportService(ref.read(appDatabaseProvider));
      final result = await service.commitPreview(preview);
      if (mounted) {
        setState(() {
          _commitResult = result;
          _busy = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString();
          _busy = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = ref.watch(appSettingsProvider).isArabic;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isArabic ? 'استيراد JSON / CSV محليًا' : 'Local JSON / CSV Import',
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          isArabic
                              ? 'اختر ملف JSON أو CSV من جهازك للمعاينة والتحقق قبل الحفظ.'
                              : 'Pick a JSON or CSV file from your device to validate and preview before importing.',
                          style: theme.textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: [
                            FilledButton.icon(
                              onPressed: _busy ? null : _pickFile,
                              icon: const Icon(Icons.folder_open_rounded),
                              label: Text(
                                isArabic ? 'اختيار ملف' : 'Pick File',
                              ),
                            ),
                            OutlinedButton.icon(
                              onPressed: _busy
                                  ? null
                                  : () => _pasteContent(isArabic),
                              icon: const Icon(Icons.content_paste_rounded),
                              label: Text(
                                isArabic ? 'لصق نص' : 'Paste Content',
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                if (_busy) ...[
                  const SizedBox(height: 16),
                  const Center(child: CircularProgressIndicator()),
                ],
                if (_error != null) ...[
                  const SizedBox(height: 16),
                  Card(
                    color: scheme.errorContainer,
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Text(
                        _error!,
                        style: TextStyle(color: scheme.onErrorContainer),
                      ),
                    ),
                  ),
                ],
                if (_preview != null) ...[
                  const SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            '${_preview!.fileName} (${_preview!.format.toUpperCase()})',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            isArabic
                                ? 'إجمالي الصفوف: ${_preview!.totalRows} • المؤهلة: ${_preview!.eligibleCount} • المكررة: ${_preview!.duplicateCount} • المرفوضة: ${_preview!.rejectedCount}'
                                : 'Total: ${_preview!.totalRows} • Eligible: ${_preview!.eligibleCount} • Duplicates: ${_preview!.duplicateCount} • Rejected: ${_preview!.rejectedCount}',
                          ),
                          if (_preview!.eligibleCount > 0) ...[
                            const SizedBox(height: 12),
                            FilledButton.icon(
                              onPressed: _busy ? null : _commitImport,
                              icon: const Icon(Icons.download_done_rounded),
                              label: Text(
                                isArabic
                                    ? 'نسخ احتياطي واستيراد (${_preview!.eligibleCount})'
                                    : 'Backup & Import (${_preview!.eligibleCount})',
                              ),
                            ),
                          ],
                          if (_preview!.rejectedRows.isNotEmpty) ...[
                            const SizedBox(height: 14),
                            Text(
                              isArabic ? 'السجلات المرفوضة:' : 'Rejected Rows:',
                              style: theme.textTheme.titleSmall?.copyWith(
                                color: scheme.error,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 6),
                            for (final r in _preview!.rejectedRows.take(15))
                              Padding(
                                padding: const EdgeInsets.only(bottom: 6),
                                child: Text(
                                  '#${r.rowNumber} (${r.preview}): ${r.reasons.join(" ")}',
                                  style: theme.textTheme.bodySmall,
                                ),
                              ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
                if (_commitResult != null) ...[
                  const SizedBox(height: 16),
                  Card(
                    color: scheme.primaryContainer,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isArabic
                                ? 'تم الاستيراد بنجاح: ${_commitResult!.insertedCount} اقتباس جديد'
                                : 'Imported ${_commitResult!.insertedCount} new quotes successfully',
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: scheme.onPrimaryContainer,
                            ),
                          ),
                          if (_commitResult!.backupPath != null) ...[
                            const SizedBox(height: 4),
                            Text(
                              isArabic
                                  ? 'النسخة الاحتياطية: ${_commitResult!.backupPath}'
                                  : 'Backup saved: ${_commitResult!.backupPath}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: scheme.onPrimaryContainer,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
