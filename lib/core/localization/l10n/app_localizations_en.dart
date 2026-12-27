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

  @override
  String get islamicLibraryTitle => 'Islamic Library';

  @override
  String get islamicLibrarySubtitle =>
      'Offline Holy Quran, Tafsir & verified classical sources';

  @override
  String get islamicLibraryCardAction => 'Open Library';

  @override
  String get quranSectionTitle => 'Holy Quran';

  @override
  String get quranSectionSubtitle =>
      'Browse Surahs in Uthmani script with Tafsir & search';

  @override
  String get tafsirSectionTitle => 'Quran Tafsir';

  @override
  String get tafsirSectionSubtitle =>
      'Verified commentary sources strictly separated from Ayat';

  @override
  String get hadithSectionTitle => 'Prophetic Hadith';

  @override
  String get wisdomSectionTitle => 'Islamic Wisdom';

  @override
  String get adhkarSectionTitle => 'Adhkar & Duas';

  @override
  String get comingInNextPhase => 'Coming in next phase';

  @override
  String get quranSurahsTitle => 'Surahs of the Holy Quran';

  @override
  String get quranSearchHint => 'Search by Surah name or Quranic text...';

  @override
  String get filterAllSurahs => 'All';

  @override
  String get filterAvailableSurahs => 'Available to Read';

  @override
  String get filterMeccan => 'Meccan';

  @override
  String get filterMedinan => 'Medinan';

  @override
  String get revelationMeccan => 'Meccan';

  @override
  String get revelationMedinan => 'Medinan';

  @override
  String get revelationDisputed => 'Disputed';

  @override
  String get ayahCountLabel => 'Ayat';

  @override
  String get versesAvailableLabel => 'available';

  @override
  String get partialCorpusBannerTitle => 'Quran Content Completeness Notice';

  @override
  String get partialCorpusBannerBody =>
      'This initial offline edition includes 59 verified Uthmani verses out of 6,236. Missing verses are never fabricated and can be imported cleanly from an official verified dataset.';

  @override
  String get surahNotYetImportedTitle =>
      'Verses for this Surah are not imported yet';

  @override
  String get surahNotYetImportedBody =>
      'Only official Surah metadata is registered so far. To preserve scriptural integrity, no verses are generated or simulated prior to importing an official verified Quran file.';

  @override
  String get surahPartialBanner =>
      'Only selected verified Ayat from this Surah are currently bundled. Each Ayah displays its true verse number transparently.';

  @override
  String get jumpToAyahTitle => 'Jump to Ayah';

  @override
  String get jumpToAyahAction => 'Go';

  @override
  String get ayahNotAvailableInSurah =>
      'That Ayah is not bundled in this initial edition yet.';

  @override
  String get previousSurah => 'Previous Surah';

  @override
  String get nextSurah => 'Next Surah';

  @override
  String get previousAyah => 'Previous Ayah';

  @override
  String get nextAyah => 'Next Ayah';

  @override
  String get ayahDetailsTitle => 'Ayah Details';

  @override
  String get tafsirSelectionTitle => 'Select Tafsir Source';

  @override
  String get tafsirDetailsTitle => 'Ayah Tafsir';

  @override
  String get readTafsirAction => 'Tafsir';

  @override
  String get chooseTafsirSource => 'Tafsir Source';

  @override
  String get tafsirSummaryBadge =>
      'Verified Concise Summary (Not full book text)';

  @override
  String get tafsirOriginalBadge => 'Verified Original Tafsir';

  @override
  String get tafsirSummaryDisclaimer =>
      'Attribution Notice: This entry is a concise summary based on the cited Tafsir work, not the full verbatim text of the original book.';

  @override
  String get noTafsirForAyahTitle =>
      'No Tafsir entry recorded for this Ayah yet';

  @override
  String get noTafsirForAyahBody =>
      'Tafsir for this Ayah has not been imported yet. Explanations are never auto-generated.';

  @override
  String get shareAyahAsImage => 'Ayah Image';

  @override
  String get savedAyatSection => 'Saved Ayat';

  @override
  String get recentReadingSection => 'Recently Read';

  @override
  String get quranSearchResultsTitle => 'Quran Search Results';

  @override
  String get noQuranSearchResults =>
      'No matching verses found in the currently bundled Ayat.';

  @override
  String get juzLabel => 'Juz';

  @override
  String get pageLabel => 'Page';

  @override
  String get uthmaniScriptLabel => 'Original Uthmani Script';

  @override
  String get activeSourceBadge => 'Active';

  @override
  String get unifiedDiscoverySectionTitle => 'Discover Across All Sections';

  @override
  String get sectionAllRandom => 'All (Random)';

  @override
  String get sectionQuranTafsir => 'Quran & Tafsir';

  @override
  String get sectionQuranLinked => 'Ayah + Tafsir + Quote';

  @override
  String get sectionHadith => 'Prophetic Hadith';

  @override
  String get sectionIslamicWisdom => 'Islamic Wisdom';

  @override
  String get sectionAdhkar => 'Adhkar & Duas';

  @override
  String get sectionGeneralQuotes => 'Quotely Quotes';

  @override
  String get sectionThematicBundle => 'Thematic Bundle';

  @override
  String get anotherContentAction => 'More Content';

  @override
  String get anotherAyahAction => 'Another Ayah';

  @override
  String get anotherQuoteAction => 'Another Quote';

  @override
  String get anotherTafsirAction => 'Another Tafsir';

  @override
  String get modeAyahTafsir => 'Ayah + Tafsir';

  @override
  String get modeAyahQuote => 'Ayah + Quote';

  @override
  String get modeAyahTafsirQuote => 'Ayah + Tafsir + Quote';

  @override
  String get modeQuoteAyah => 'Quote + Ayah';

  @override
  String get modeRandomDiscover => 'Random Discover';

  @override
  String get relatedQuoteHeading => 'Verified Quote Related in Meaning';

  @override
  String get relationReasonLabel => 'Why it relates';

  @override
  String get humanQuoteDisclaimer =>
      'Editorially verified saying — not scripture';

  @override
  String get additionalRelatedHeading => 'More Related in This Topic';

  @override
  String get saveShareScopeTitle => 'Choose Save or Share Scope';

  @override
  String get scopeAyahOnly => 'Ayah only';

  @override
  String get scopeAyahAndTafsir => 'Ayah with Tafsir';

  @override
  String get scopeAyahAndQuote => 'Ayah with Related Quote';

  @override
  String get scopeAllTogether => 'Ayah, Tafsir & Related Quote together';

  @override
  String get dailyReflectionBadge => 'Daily Ayah & Tafsir';

  @override
  String get hadithGradeLabel => 'Grade';

  @override
  String get hadithUnverifiedGrade => 'Grade not verified';

  @override
  String get dhikrRepeatLabel => 'Established Count';

  @override
  String get inlineTafsirHeading => 'Tafsir';

  @override
  String get noInlineTafsirNotice =>
      'No verified Tafsir is recorded for this Ayah yet.';

  @override
  String get hadithLibrarySubtitle =>
      'Browse graded Hadiths with Arabic/English text & explanations';

  @override
  String get hadithSearchHint =>
      'Search Hadith text, title, narrator, or takhrij...';

  @override
  String get hadithFilterAllBooks => 'All Books';

  @override
  String get hadithFilterAllGrades => 'All Grades';

  @override
  String get hadithFilterSahih => 'Sahih (Authentic)';

  @override
  String get hadithFilterHasan => 'Hasan (Sound)';

  @override
  String get hadithFilterFavorites => 'Saved';

  @override
  String get hadithNarratorLabel => 'Narrator';

  @override
  String get hadithTakhrijLabel => 'Takhrij & Attribution';

  @override
  String get hadithExplanationLabel => 'Explanation';

  @override
  String get hadithDetailsTitle => 'Hadith Details';

  @override
  String get hadithBilingualLabel => 'AR + EN';

  @override
  String get hadithNoResultsTitle => 'No matching Hadiths found';

  @override
  String get hadithNoResultsSubtitle =>
      'Try another Arabic or English keyword or clear filters.';

  @override
  String get wisdomVerifiedPrimary => 'Verified Primary Source';

  @override
  String get wisdomAttributedCited => 'Attributed (Cited Reference)';

  @override
  String get searchLanguageFilterAll => 'All Languages';

  @override
  String get searchLanguageFilterHindi => 'हिन्दी (Hindi)';

  @override
  String get availableInDiscoveryBadge => 'Active in Discovery';
}
