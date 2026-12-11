// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Quotely';

  @override
  String get appTagline => 'Curated Bilingual Wisdom';

  @override
  String get navHome => 'Home';

  @override
  String get navDiscover => 'Discover';

  @override
  String get navSearch => 'Search';

  @override
  String get navFavorites => 'Favorites';

  @override
  String get navLibrary => 'Library';

  @override
  String get dailyQuoteBadge => 'Daily Quote';

  @override
  String get featuredQuoteLabel => 'Random Selection';

  @override
  String get newQuote => 'New Quote';

  @override
  String get copyQuote => 'Copy';

  @override
  String get shareQuote => 'Share';

  @override
  String get favoriteAdd => 'Add to Favorites';

  @override
  String get favoriteRemove => 'Remove from Favorites';

  @override
  String get favoriteAdded => 'Saved to Favorites';

  @override
  String get favoriteRemoved => 'Removed from Favorites';

  @override
  String get undo => 'Undo';

  @override
  String get copiedToClipboard => 'Quote copied to clipboard';

  @override
  String get originalTextLabel => 'Original';

  @override
  String get translationLabel => 'Translation';

  @override
  String get languageLabel => 'Language';

  @override
  String get switchToArabic => 'العربية';

  @override
  String get switchToEnglish => 'English';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeSystem => 'System';

  @override
  String get displayModeLabel => 'Display Mode';

  @override
  String get displayModeSelectedLanguage => 'App Language Only';

  @override
  String get displayModeTranslationOnly => 'Translation Only';

  @override
  String get displayModeOriginalAndTranslation => 'Original + Translation';

  @override
  String get attributionVerified => 'Verified Editorial';

  @override
  String get attributionAttributed => 'Attributed';

  @override
  String get attributionTraditional => 'Traditional Proverb';

  @override
  String get attributionPersonal => 'Personal Note';

  @override
  String get attributionUnverified => 'Personal · Unverified';

  @override
  String get offlineReady => 'Offline Library';

  @override
  String quotesCountLabel(int count) {
    return '$count Curated Quotes';
  }

  @override
  String get emptyQuotesTitle => 'No eligible quotations available';

  @override
  String get emptyQuotesSubtitle =>
      'No quotations with valid text were found for the selected language.';

  @override
  String get errorLoadingQuotes => 'Unable to load quotations';

  @override
  String get retry => 'Retry';

  @override
  String get sourceLabel => 'Source';

  @override
  String get discoverTitle => 'Discover';

  @override
  String get discoverSubtitle =>
      'Explore verified wisdom across 15 curated themes';

  @override
  String get featuredEditorialSection => 'Featured Editorial';

  @override
  String get categoriesSection => 'Categories';

  @override
  String categoryQuotesCount(int count) {
    return '$count quotes';
  }

  @override
  String get searchTitle => 'Search';

  @override
  String get searchHint => 'Search quotes, authors, or categories...';

  @override
  String searchResultsCount(int count) {
    return '$count results';
  }

  @override
  String get searchEmptyPromptTitle => 'Search the Offline Library';

  @override
  String get searchEmptyPromptSubtitle =>
      'Type in Arabic, English, or both to search across quotations, authors, and categories.';

  @override
  String get searchNoResultsTitle => 'No matching quotations';

  @override
  String get searchNoResultsSubtitle =>
      'Try a different word, author name, or clear active filters.';

  @override
  String get filterAll => 'All';

  @override
  String get filterEditorial => 'Editorial';

  @override
  String get filterPersonal => 'Personal';

  @override
  String get clearFilters => 'Clear filters';

  @override
  String get favoritesTitle => 'Favorites';

  @override
  String get favoritesSearchHint => 'Search saved quotes...';

  @override
  String get favoritesEmptyTitle => 'No saved quotations yet';

  @override
  String get favoritesEmptySubtitle =>
      'Tap the heart icon on any quote to build your personal collection.';

  @override
  String get libraryTitle => 'My Library';

  @override
  String get tabMyQuotes => 'My Quotes';

  @override
  String get tabHistory => 'History';

  @override
  String get historyTitle => 'Reading History';

  @override
  String get historyClear => 'Clear History';

  @override
  String get historyClearConfirmTitle => 'Clear reading history?';

  @override
  String get historyClearConfirmBody =>
      'This removes your local viewing history. Your favorites and personal quotes will remain untouched.';

  @override
  String get historyCleared => 'Reading history cleared';

  @override
  String get historyEmptyTitle => 'No reading history yet';

  @override
  String get historyEmptySubtitle =>
      'Quotations you explore will appear here for quick revisiting.';

  @override
  String get myQuotesEmptyTitle => 'No personal quotes yet';

  @override
  String get myQuotesEmptySubtitle =>
      'Capture your own reflections or memorable lines offline.';

  @override
  String get addQuoteTitle => 'Add Personal Quote';

  @override
  String get editQuoteTitle => 'Edit Personal Quote';

  @override
  String get addQuoteAction => 'Add Quote';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get quoteTextFieldLabel => 'Quotation Text *';

  @override
  String get quoteTextFieldHint => 'Write your quotation here...';

  @override
  String get quoteTextRequiredError => 'Please enter the quotation text.';

  @override
  String get quoteLanguageLabel => 'Original Language';

  @override
  String get categoryLabel => 'Category *';

  @override
  String get authorOptionalLabel => 'Author (Optional)';

  @override
  String get authorOptionalHint => 'Leave blank for a personal note';

  @override
  String get authorUnverifiedNotice =>
      'User-entered author attributions are labeled as unverified personal notes and do not enter the editorial catalog.';

  @override
  String get translationOptionalLabel => 'Optional Translation';

  @override
  String get translationOptionalHint =>
      'Add an Arabic or English translation (optional)';

  @override
  String get deleteQuoteConfirmTitle => 'Delete personal quote?';

  @override
  String get deleteQuoteConfirmBody =>
      'This personal quotation will be permanently removed from your device.';

  @override
  String get quoteSaved => 'Personal quote saved';

  @override
  String get quoteUpdated => 'Personal quote updated';

  @override
  String get quoteDeleted => 'Personal quote deleted';

  @override
  String get imageGeneratorTitle => 'Quote Image Studio';

  @override
  String get imageTemplateLabel => 'Visual Template';

  @override
  String get saveImageAction => 'Save Image';

  @override
  String get shareImageAction => 'Share Image';

  @override
  String get imageSavedSuccess => 'Quote image saved locally';

  @override
  String get imageExportError => 'Unable to export quote image';

  @override
  String get createImageTooltip => 'Create Image';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get themeSectionTitle => 'Appearance';

  @override
  String get notificationsSectionTitle => 'Daily Reminder';

  @override
  String get dailyNotificationToggleTitle => 'Daily Quote Notification';

  @override
  String get dailyNotificationToggleSubtitle =>
      'Receive an optional daily reminder locally on this device.';

  @override
  String get dailyNotificationTimeLabel => 'Reminder Time';

  @override
  String get notificationPermissionDenied =>
      'Notification permission was denied.';

  @override
  String get aboutSectionTitle => 'About & Privacy';

  @override
  String get aboutAppDescription =>
      'Quotely is an offline-first bilingual quotation app built with verified public-domain literature and classical wisdom.';

  @override
  String get privacyTitle => 'Privacy First';

  @override
  String get privacyDescription =>
      'No account required. Favorites, history, and personal quotes are stored strictly on your device with zero tracking or external servers.';
}
