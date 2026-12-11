import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/core/localization/l10n/app_localizations.dart';
import 'package:quotely/features/discover/presentation/discover_providers.dart';
import 'package:quotely/features/quotes/presentation/library_actions.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';

/// Opens a modal bottom sheet for creating or editing a personal user quote.
Future<void> showUserQuoteEditorSheet({
  required BuildContext context,
  QuoteWithDetails? existing,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) => _UserQuoteEditorSheet(existing: existing),
  );
}

class _UserQuoteEditorSheet extends ConsumerStatefulWidget {
  const _UserQuoteEditorSheet({this.existing});

  final QuoteWithDetails? existing;

  @override
  ConsumerState<_UserQuoteEditorSheet> createState() =>
      _UserQuoteEditorSheetState();
}

class _UserQuoteEditorSheetState extends ConsumerState<_UserQuoteEditorSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _quoteController;
  late final TextEditingController _authorController;
  late final TextEditingController _translationController;

  late String _selectedLanguage;
  int? _selectedCategoryId;
  bool _isSaving = false;

  bool get _isEditing => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    final defaultLang = ref.read(appSettingsProvider).languageCode;

    _selectedLanguage = existing?.quote.originalLanguage ?? defaultLang;
    _selectedCategoryId = existing?.category.id;

    _quoteController = TextEditingController(
      text: existing?.quote.originalText ?? '',
    );

    final existingAuthorIsGeneric =
        existing?.author.sourceReference == 'User-created personal entry';
    _authorController = TextEditingController(
      text: (existing != null && !existingAuthorIsGeneric)
          ? existing.author.nameEn
          : '',
    );

    final existingTrans = existing == null
        ? ''
        : (existing.quote.originalLanguage == 'ar'
              ? (existing.quote.englishTranslation ?? '')
              : (existing.quote.arabicTranslation ?? ''));
    _translationController = TextEditingController(text: existingTrans);
  }

  @override
  void dispose() {
    _quoteController.dispose();
    _authorController.dispose();
    _translationController.dispose();
    super.dispose();
  }

  Future<void> _submit(List<CategoryWithCount> categories) async {
    if (!_formKey.currentState!.validate()) return;
    final categoryId =
        _selectedCategoryId ??
        (categories.isNotEmpty ? categories.first.category.id : null);
    if (categoryId == null) return;

    setState(() => _isSaving = true);
    final l10n = AppLocalizations.of(context);
    final actions = ref.read(libraryActionsProvider);

    final cleanText = _quoteController.text.trim();
    final cleanAuthor = _authorController.text.trim();
    final cleanTrans = _translationController.text.trim();

    final arTrans = _selectedLanguage == 'en' && cleanTrans.isNotEmpty
        ? cleanTrans
        : null;
    final enTrans = _selectedLanguage == 'ar' && cleanTrans.isNotEmpty
        ? cleanTrans
        : null;

    try {
      if (_isEditing) {
        await actions.updateUserQuote(
          quoteId: widget.existing!.quote.id,
          originalText: cleanText,
          originalLanguage: _selectedLanguage,
          categoryId: categoryId,
          authorName: cleanAuthor,
          arabicTranslation: arTrans,
          englishTranslation: enTrans,
        );
      } else {
        await actions.createUserQuote(
          originalText: cleanText,
          originalLanguage: _selectedLanguage,
          categoryId: categoryId,
          authorName: cleanAuthor,
          arabicTranslation: arTrans,
          englishTranslation: enTrans,
        );
      }

      if (!mounted) return;
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(_isEditing ? l10n.quoteUpdated : l10n.quoteSaved),
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 2),
          ),
        );
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final settings = ref.watch(appSettingsProvider);
    final categoriesAsync = ref.watch(categoriesWithCountsProvider);
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(20, 4, 20, 20 + bottomInset),
        child: categoriesAsync.when(
          loading: () => const Padding(
            padding: EdgeInsets.all(32),
            child: Center(child: CircularProgressIndicator.adaptive()),
          ),
          error: (_, _) => Center(child: Text(l10n.errorLoadingQuotes)),
          data: (categories) {
            final effectiveCatId =
                _selectedCategoryId ??
                (categories.isNotEmpty ? categories.first.category.id : null);

            return Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    _isEditing ? l10n.editQuoteTitle : l10n.addQuoteTitle,
                    style: theme.textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),

                  // Quote text (required, trimmed)
                  TextFormField(
                    key: const Key('user_quote_text_field'),
                    controller: _quoteController,
                    maxLines: 3,
                    textDirection: _selectedLanguage == 'ar'
                        ? TextDirection.rtl
                        : TextDirection.ltr,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return l10n.quoteTextRequiredError;
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      labelText: l10n.quoteTextFieldLabel,
                      hintText: l10n.quoteTextFieldHint,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Language selector
                  Text(
                    l10n.quoteLanguageLabel,
                    style: theme.textTheme.labelLarge,
                  ),
                  const SizedBox(height: 6),
                  SegmentedButton<String>(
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
                    selected: {_selectedLanguage},
                    onSelectionChanged: (selection) {
                      setState(() => _selectedLanguage = selection.first);
                    },
                  ),
                  const SizedBox(height: 14),

                  // Category picker
                  DropdownButtonFormField<int>(
                    key: const Key('user_quote_category_dropdown'),
                    initialValue: effectiveCatId,
                    decoration: InputDecoration(
                      labelText: l10n.categoryLabel,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    items: categories
                        .map(
                          (entry) => DropdownMenuItem<int>(
                            value: entry.category.id,
                            child: Text(
                              settings.isArabic
                                  ? entry.category.nameAr
                                  : entry.category.nameEn,
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      setState(() => _selectedCategoryId = value);
                    },
                  ),
                  const SizedBox(height: 14),

                  // Optional author
                  TextFormField(
                    key: const Key('user_quote_author_field'),
                    controller: _authorController,
                    decoration: InputDecoration(
                      labelText: l10n.authorOptionalLabel,
                      hintText: l10n.authorOptionalHint,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.info_outline_rounded,
                        size: 15,
                        color: scheme.secondary,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          l10n.authorUnverifiedNotice,
                          style: theme.textTheme.labelMedium,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // Optional translation
                  TextFormField(
                    key: const Key('user_quote_translation_field'),
                    controller: _translationController,
                    maxLines: 2,
                    decoration: InputDecoration(
                      labelText: l10n.translationOptionalLabel,
                      hintText: l10n.translationOptionalHint,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: _isSaving
                              ? null
                              : () => Navigator.of(context).pop(),
                          child: Text(l10n.cancel),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 2,
                        child: FilledButton(
                          key: const Key('user_quote_save_button'),
                          onPressed: _isSaving
                              ? null
                              : () => _submit(categories),
                          child: Text(l10n.save),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
