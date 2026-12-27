import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Quotely'**
  String get appTitle;

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'Curated Bilingual Wisdom'**
  String get appTagline;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navDiscover.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get navDiscover;

  /// No description provided for @navSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get navSearch;

  /// No description provided for @navFavorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get navFavorites;

  /// No description provided for @navLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get navLibrary;

  /// No description provided for @dailyQuoteBadge.
  ///
  /// In en, this message translates to:
  /// **'Daily Quote'**
  String get dailyQuoteBadge;

  /// No description provided for @featuredQuoteLabel.
  ///
  /// In en, this message translates to:
  /// **'Random Selection'**
  String get featuredQuoteLabel;

  /// No description provided for @newQuote.
  ///
  /// In en, this message translates to:
  /// **'New Quote'**
  String get newQuote;

  /// No description provided for @copyQuote.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copyQuote;

  /// No description provided for @shareQuote.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get shareQuote;

  /// No description provided for @favoriteAdd.
  ///
  /// In en, this message translates to:
  /// **'Add to Favorites'**
  String get favoriteAdd;

  /// No description provided for @favoriteRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove from Favorites'**
  String get favoriteRemove;

  /// No description provided for @favoriteAdded.
  ///
  /// In en, this message translates to:
  /// **'Saved to Favorites'**
  String get favoriteAdded;

  /// No description provided for @favoriteRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed from Favorites'**
  String get favoriteRemoved;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @copiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Quote copied to clipboard'**
  String get copiedToClipboard;

  /// No description provided for @originalTextLabel.
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get originalTextLabel;

  /// No description provided for @translationLabel.
  ///
  /// In en, this message translates to:
  /// **'Translation'**
  String get translationLabel;

  /// No description provided for @languageLabel.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageLabel;

  /// No description provided for @switchToArabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get switchToArabic;

  /// No description provided for @switchToEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get switchToEnglish;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @displayModeLabel.
  ///
  /// In en, this message translates to:
  /// **'Display Mode'**
  String get displayModeLabel;

  /// No description provided for @displayModeSelectedLanguage.
  ///
  /// In en, this message translates to:
  /// **'App Language Only'**
  String get displayModeSelectedLanguage;

  /// No description provided for @displayModeTranslationOnly.
  ///
  /// In en, this message translates to:
  /// **'Translation Only'**
  String get displayModeTranslationOnly;

  /// No description provided for @displayModeOriginalAndTranslation.
  ///
  /// In en, this message translates to:
  /// **'Original + Translation'**
  String get displayModeOriginalAndTranslation;

  /// No description provided for @attributionVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified Editorial'**
  String get attributionVerified;

  /// No description provided for @attributionAttributed.
  ///
  /// In en, this message translates to:
  /// **'Attributed'**
  String get attributionAttributed;

  /// No description provided for @attributionTraditional.
  ///
  /// In en, this message translates to:
  /// **'Traditional Proverb'**
  String get attributionTraditional;

  /// No description provided for @attributionPersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal Note'**
  String get attributionPersonal;

  /// No description provided for @attributionUnverified.
  ///
  /// In en, this message translates to:
  /// **'Personal · Unverified'**
  String get attributionUnverified;

  /// No description provided for @offlineReady.
  ///
  /// In en, this message translates to:
  /// **'Offline Library'**
  String get offlineReady;

  /// No description provided for @quotesCountLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} Curated Quotes'**
  String quotesCountLabel(int count);

  /// No description provided for @emptyQuotesTitle.
  ///
  /// In en, this message translates to:
  /// **'No eligible quotations available'**
  String get emptyQuotesTitle;

  /// No description provided for @emptyQuotesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'No quotations with valid text were found for the selected language.'**
  String get emptyQuotesSubtitle;

  /// No description provided for @errorLoadingQuotes.
  ///
  /// In en, this message translates to:
  /// **'Unable to load quotations'**
  String get errorLoadingQuotes;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @sourceLabel.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get sourceLabel;

  /// No description provided for @discoverTitle.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get discoverTitle;

  /// No description provided for @discoverSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Explore verified wisdom across 15 curated themes'**
  String get discoverSubtitle;

  /// No description provided for @featuredEditorialSection.
  ///
  /// In en, this message translates to:
  /// **'Featured Editorial'**
  String get featuredEditorialSection;

  /// No description provided for @categoriesSection.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categoriesSection;

  /// No description provided for @categoryQuotesCount.
  ///
  /// In en, this message translates to:
  /// **'{count} quotes'**
  String categoryQuotesCount(int count);

  /// No description provided for @searchTitle.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchTitle;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search quotes, authors, or categories...'**
  String get searchHint;

  /// No description provided for @searchResultsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} results'**
  String searchResultsCount(int count);

  /// No description provided for @searchEmptyPromptTitle.
  ///
  /// In en, this message translates to:
  /// **'Search the Offline Library'**
  String get searchEmptyPromptTitle;

  /// No description provided for @searchEmptyPromptSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Type in Arabic, English, or both to search across quotations, authors, and categories.'**
  String get searchEmptyPromptSubtitle;

  /// No description provided for @searchNoResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'No matching quotations'**
  String get searchNoResultsTitle;

  /// No description provided for @searchNoResultsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Try a different word, author name, or clear active filters.'**
  String get searchNoResultsSubtitle;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @filterEditorial.
  ///
  /// In en, this message translates to:
  /// **'Editorial'**
  String get filterEditorial;

  /// No description provided for @filterPersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get filterPersonal;

  /// No description provided for @clearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get clearFilters;

  /// No description provided for @favoritesTitle.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favoritesTitle;

  /// No description provided for @favoritesSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search saved quotes...'**
  String get favoritesSearchHint;

  /// No description provided for @favoritesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No saved quotations yet'**
  String get favoritesEmptyTitle;

  /// No description provided for @favoritesEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart icon on any quote to build your personal collection.'**
  String get favoritesEmptySubtitle;

  /// No description provided for @libraryTitle.
  ///
  /// In en, this message translates to:
  /// **'My Library'**
  String get libraryTitle;

  /// No description provided for @tabMyQuotes.
  ///
  /// In en, this message translates to:
  /// **'My Quotes'**
  String get tabMyQuotes;

  /// No description provided for @tabHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get tabHistory;

  /// No description provided for @historyTitle.
  ///
  /// In en, this message translates to:
  /// **'Reading History'**
  String get historyTitle;

  /// No description provided for @historyClear.
  ///
  /// In en, this message translates to:
  /// **'Clear History'**
  String get historyClear;

  /// No description provided for @historyClearConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear reading history?'**
  String get historyClearConfirmTitle;

  /// No description provided for @historyClearConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This removes your local viewing history. Your favorites and personal quotes will remain untouched.'**
  String get historyClearConfirmBody;

  /// No description provided for @historyCleared.
  ///
  /// In en, this message translates to:
  /// **'Reading history cleared'**
  String get historyCleared;

  /// No description provided for @historyEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No reading history yet'**
  String get historyEmptyTitle;

  /// No description provided for @historyEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Quotations you explore will appear here for quick revisiting.'**
  String get historyEmptySubtitle;

  /// No description provided for @myQuotesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No personal quotes yet'**
  String get myQuotesEmptyTitle;

  /// No description provided for @myQuotesEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Capture your own reflections or memorable lines offline.'**
  String get myQuotesEmptySubtitle;

  /// No description provided for @addQuoteTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Personal Quote'**
  String get addQuoteTitle;

  /// No description provided for @editQuoteTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Personal Quote'**
  String get editQuoteTitle;

  /// No description provided for @addQuoteAction.
  ///
  /// In en, this message translates to:
  /// **'Add Quote'**
  String get addQuoteAction;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @quoteTextFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Quotation Text *'**
  String get quoteTextFieldLabel;

  /// No description provided for @quoteTextFieldHint.
  ///
  /// In en, this message translates to:
  /// **'Write your quotation here...'**
  String get quoteTextFieldHint;

  /// No description provided for @quoteTextRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Please enter the quotation text.'**
  String get quoteTextRequiredError;

  /// No description provided for @quoteLanguageLabel.
  ///
  /// In en, this message translates to:
  /// **'Original Language'**
  String get quoteLanguageLabel;

  /// No description provided for @categoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category *'**
  String get categoryLabel;

  /// No description provided for @authorOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Author (Optional)'**
  String get authorOptionalLabel;

  /// No description provided for @authorOptionalHint.
  ///
  /// In en, this message translates to:
  /// **'Leave blank for a personal note'**
  String get authorOptionalHint;

  /// No description provided for @authorUnverifiedNotice.
  ///
  /// In en, this message translates to:
  /// **'User-entered author attributions are labeled as unverified personal notes and do not enter the editorial catalog.'**
  String get authorUnverifiedNotice;

  /// No description provided for @translationOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Optional Translation'**
  String get translationOptionalLabel;

  /// No description provided for @translationOptionalHint.
  ///
  /// In en, this message translates to:
  /// **'Add an Arabic or English translation (optional)'**
  String get translationOptionalHint;

  /// No description provided for @deleteQuoteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete personal quote?'**
  String get deleteQuoteConfirmTitle;

  /// No description provided for @deleteQuoteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This personal quotation will be permanently removed from your device.'**
  String get deleteQuoteConfirmBody;

  /// No description provided for @quoteSaved.
  ///
  /// In en, this message translates to:
  /// **'Personal quote saved'**
  String get quoteSaved;

  /// No description provided for @quoteUpdated.
  ///
  /// In en, this message translates to:
  /// **'Personal quote updated'**
  String get quoteUpdated;

  /// No description provided for @quoteDeleted.
  ///
  /// In en, this message translates to:
  /// **'Personal quote deleted'**
  String get quoteDeleted;

  /// No description provided for @imageGeneratorTitle.
  ///
  /// In en, this message translates to:
  /// **'Quote Image Studio'**
  String get imageGeneratorTitle;

  /// No description provided for @imageTemplateLabel.
  ///
  /// In en, this message translates to:
  /// **'Visual Template'**
  String get imageTemplateLabel;

  /// No description provided for @saveImageAction.
  ///
  /// In en, this message translates to:
  /// **'Save Image'**
  String get saveImageAction;

  /// No description provided for @shareImageAction.
  ///
  /// In en, this message translates to:
  /// **'Share Image'**
  String get shareImageAction;

  /// No description provided for @imageSavedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Quote image saved locally'**
  String get imageSavedSuccess;

  /// No description provided for @imageExportError.
  ///
  /// In en, this message translates to:
  /// **'Unable to export quote image'**
  String get imageExportError;

  /// No description provided for @createImageTooltip.
  ///
  /// In en, this message translates to:
  /// **'Create Image'**
  String get createImageTooltip;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @themeSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get themeSectionTitle;

  /// No description provided for @notificationsSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Reminder'**
  String get notificationsSectionTitle;

  /// No description provided for @dailyNotificationToggleTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Quote Notification'**
  String get dailyNotificationToggleTitle;

  /// No description provided for @dailyNotificationToggleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Receive an optional daily reminder locally on this device.'**
  String get dailyNotificationToggleSubtitle;

  /// No description provided for @dailyNotificationTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Reminder Time'**
  String get dailyNotificationTimeLabel;

  /// No description provided for @notificationPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Notification permission was denied.'**
  String get notificationPermissionDenied;

  /// No description provided for @aboutSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'About & Privacy'**
  String get aboutSectionTitle;

  /// No description provided for @aboutAppDescription.
  ///
  /// In en, this message translates to:
  /// **'Quotely is an offline-first bilingual quotation app built with verified public-domain literature and classical wisdom.'**
  String get aboutAppDescription;

  /// No description provided for @privacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy First'**
  String get privacyTitle;

  /// No description provided for @privacyDescription.
  ///
  /// In en, this message translates to:
  /// **'No account required. Favorites, history, and personal quotes are stored strictly on your device with zero tracking or external servers.'**
  String get privacyDescription;

  /// No description provided for @islamicLibraryTitle.
  ///
  /// In en, this message translates to:
  /// **'Islamic Library'**
  String get islamicLibraryTitle;

  /// No description provided for @islamicLibrarySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Offline Holy Quran, Tafsir & verified classical sources'**
  String get islamicLibrarySubtitle;

  /// No description provided for @islamicLibraryCardAction.
  ///
  /// In en, this message translates to:
  /// **'Open Library'**
  String get islamicLibraryCardAction;

  /// No description provided for @quranSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Holy Quran'**
  String get quranSectionTitle;

  /// No description provided for @quranSectionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Browse Surahs in Uthmani script with Tafsir & search'**
  String get quranSectionSubtitle;

  /// No description provided for @tafsirSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Quran Tafsir'**
  String get tafsirSectionTitle;

  /// No description provided for @tafsirSectionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Verified commentary sources strictly separated from Ayat'**
  String get tafsirSectionSubtitle;

  /// No description provided for @hadithSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Prophetic Hadith'**
  String get hadithSectionTitle;

  /// No description provided for @wisdomSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Islamic Wisdom'**
  String get wisdomSectionTitle;

  /// No description provided for @adhkarSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Adhkar & Duas'**
  String get adhkarSectionTitle;

  /// No description provided for @comingInNextPhase.
  ///
  /// In en, this message translates to:
  /// **'Coming in next phase'**
  String get comingInNextPhase;

  /// No description provided for @quranSurahsTitle.
  ///
  /// In en, this message translates to:
  /// **'Surahs of the Holy Quran'**
  String get quranSurahsTitle;

  /// No description provided for @quranSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by Surah name or Quranic text...'**
  String get quranSearchHint;

  /// No description provided for @filterAllSurahs.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAllSurahs;

  /// No description provided for @filterAvailableSurahs.
  ///
  /// In en, this message translates to:
  /// **'Available to Read'**
  String get filterAvailableSurahs;

  /// No description provided for @filterMeccan.
  ///
  /// In en, this message translates to:
  /// **'Meccan'**
  String get filterMeccan;

  /// No description provided for @filterMedinan.
  ///
  /// In en, this message translates to:
  /// **'Medinan'**
  String get filterMedinan;

  /// No description provided for @revelationMeccan.
  ///
  /// In en, this message translates to:
  /// **'Meccan'**
  String get revelationMeccan;

  /// No description provided for @revelationMedinan.
  ///
  /// In en, this message translates to:
  /// **'Medinan'**
  String get revelationMedinan;

  /// No description provided for @revelationDisputed.
  ///
  /// In en, this message translates to:
  /// **'Disputed'**
  String get revelationDisputed;

  /// No description provided for @ayahCountLabel.
  ///
  /// In en, this message translates to:
  /// **'Ayat'**
  String get ayahCountLabel;

  /// No description provided for @versesAvailableLabel.
  ///
  /// In en, this message translates to:
  /// **'available'**
  String get versesAvailableLabel;

  /// No description provided for @partialCorpusBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Quran Content Completeness Notice'**
  String get partialCorpusBannerTitle;

  /// No description provided for @partialCorpusBannerBody.
  ///
  /// In en, this message translates to:
  /// **'This initial offline edition includes 59 verified Uthmani verses out of 6,236. Missing verses are never fabricated and can be imported cleanly from an official verified dataset.'**
  String get partialCorpusBannerBody;

  /// No description provided for @surahNotYetImportedTitle.
  ///
  /// In en, this message translates to:
  /// **'Verses for this Surah are not imported yet'**
  String get surahNotYetImportedTitle;

  /// No description provided for @surahNotYetImportedBody.
  ///
  /// In en, this message translates to:
  /// **'Only official Surah metadata is registered so far. To preserve scriptural integrity, no verses are generated or simulated prior to importing an official verified Quran file.'**
  String get surahNotYetImportedBody;

  /// No description provided for @surahPartialBanner.
  ///
  /// In en, this message translates to:
  /// **'Only selected verified Ayat from this Surah are currently bundled. Each Ayah displays its true verse number transparently.'**
  String get surahPartialBanner;

  /// No description provided for @jumpToAyahTitle.
  ///
  /// In en, this message translates to:
  /// **'Jump to Ayah'**
  String get jumpToAyahTitle;

  /// No description provided for @jumpToAyahAction.
  ///
  /// In en, this message translates to:
  /// **'Go'**
  String get jumpToAyahAction;

  /// No description provided for @ayahNotAvailableInSurah.
  ///
  /// In en, this message translates to:
  /// **'That Ayah is not bundled in this initial edition yet.'**
  String get ayahNotAvailableInSurah;

  /// No description provided for @previousSurah.
  ///
  /// In en, this message translates to:
  /// **'Previous Surah'**
  String get previousSurah;

  /// No description provided for @nextSurah.
  ///
  /// In en, this message translates to:
  /// **'Next Surah'**
  String get nextSurah;

  /// No description provided for @previousAyah.
  ///
  /// In en, this message translates to:
  /// **'Previous Ayah'**
  String get previousAyah;

  /// No description provided for @nextAyah.
  ///
  /// In en, this message translates to:
  /// **'Next Ayah'**
  String get nextAyah;

  /// No description provided for @ayahDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Ayah Details'**
  String get ayahDetailsTitle;

  /// No description provided for @tafsirSelectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Tafsir Source'**
  String get tafsirSelectionTitle;

  /// No description provided for @tafsirDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Ayah Tafsir'**
  String get tafsirDetailsTitle;

  /// No description provided for @readTafsirAction.
  ///
  /// In en, this message translates to:
  /// **'Tafsir'**
  String get readTafsirAction;

  /// No description provided for @chooseTafsirSource.
  ///
  /// In en, this message translates to:
  /// **'Tafsir Source'**
  String get chooseTafsirSource;

  /// No description provided for @tafsirSummaryBadge.
  ///
  /// In en, this message translates to:
  /// **'Verified Concise Summary (Not full book text)'**
  String get tafsirSummaryBadge;

  /// No description provided for @tafsirOriginalBadge.
  ///
  /// In en, this message translates to:
  /// **'Verified Original Tafsir'**
  String get tafsirOriginalBadge;

  /// No description provided for @tafsirSummaryDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Attribution Notice: This entry is a concise summary based on the cited Tafsir work, not the full verbatim text of the original book.'**
  String get tafsirSummaryDisclaimer;

  /// No description provided for @noTafsirForAyahTitle.
  ///
  /// In en, this message translates to:
  /// **'No Tafsir entry recorded for this Ayah yet'**
  String get noTafsirForAyahTitle;

  /// No description provided for @noTafsirForAyahBody.
  ///
  /// In en, this message translates to:
  /// **'Tafsir for this Ayah has not been imported yet. Explanations are never auto-generated.'**
  String get noTafsirForAyahBody;

  /// No description provided for @shareAyahAsImage.
  ///
  /// In en, this message translates to:
  /// **'Ayah Image'**
  String get shareAyahAsImage;

  /// No description provided for @savedAyatSection.
  ///
  /// In en, this message translates to:
  /// **'Saved Ayat'**
  String get savedAyatSection;

  /// No description provided for @recentReadingSection.
  ///
  /// In en, this message translates to:
  /// **'Recently Read'**
  String get recentReadingSection;

  /// No description provided for @quranSearchResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'Quran Search Results'**
  String get quranSearchResultsTitle;

  /// No description provided for @noQuranSearchResults.
  ///
  /// In en, this message translates to:
  /// **'No matching verses found in the currently bundled Ayat.'**
  String get noQuranSearchResults;

  /// No description provided for @juzLabel.
  ///
  /// In en, this message translates to:
  /// **'Juz'**
  String get juzLabel;

  /// No description provided for @pageLabel.
  ///
  /// In en, this message translates to:
  /// **'Page'**
  String get pageLabel;

  /// No description provided for @uthmaniScriptLabel.
  ///
  /// In en, this message translates to:
  /// **'Original Uthmani Script'**
  String get uthmaniScriptLabel;

  /// No description provided for @activeSourceBadge.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get activeSourceBadge;

  /// No description provided for @unifiedDiscoverySectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Discover Across All Sections'**
  String get unifiedDiscoverySectionTitle;

  /// No description provided for @sectionAllRandom.
  ///
  /// In en, this message translates to:
  /// **'All (Random)'**
  String get sectionAllRandom;

  /// No description provided for @sectionQuranTafsir.
  ///
  /// In en, this message translates to:
  /// **'Quran & Tafsir'**
  String get sectionQuranTafsir;

  /// No description provided for @sectionQuranLinked.
  ///
  /// In en, this message translates to:
  /// **'Ayah + Tafsir + Quote'**
  String get sectionQuranLinked;

  /// No description provided for @sectionHadith.
  ///
  /// In en, this message translates to:
  /// **'Prophetic Hadith'**
  String get sectionHadith;

  /// No description provided for @sectionIslamicWisdom.
  ///
  /// In en, this message translates to:
  /// **'Islamic Wisdom'**
  String get sectionIslamicWisdom;

  /// No description provided for @sectionAdhkar.
  ///
  /// In en, this message translates to:
  /// **'Adhkar & Duas'**
  String get sectionAdhkar;

  /// No description provided for @sectionGeneralQuotes.
  ///
  /// In en, this message translates to:
  /// **'Quotely Quotes'**
  String get sectionGeneralQuotes;

  /// No description provided for @sectionThematicBundle.
  ///
  /// In en, this message translates to:
  /// **'Thematic Bundle'**
  String get sectionThematicBundle;

  /// No description provided for @anotherContentAction.
  ///
  /// In en, this message translates to:
  /// **'More Content'**
  String get anotherContentAction;

  /// No description provided for @anotherAyahAction.
  ///
  /// In en, this message translates to:
  /// **'Another Ayah'**
  String get anotherAyahAction;

  /// No description provided for @anotherQuoteAction.
  ///
  /// In en, this message translates to:
  /// **'Another Quote'**
  String get anotherQuoteAction;

  /// No description provided for @anotherTafsirAction.
  ///
  /// In en, this message translates to:
  /// **'Another Tafsir'**
  String get anotherTafsirAction;

  /// No description provided for @modeAyahTafsir.
  ///
  /// In en, this message translates to:
  /// **'Ayah + Tafsir'**
  String get modeAyahTafsir;

  /// No description provided for @modeAyahQuote.
  ///
  /// In en, this message translates to:
  /// **'Ayah + Quote'**
  String get modeAyahQuote;

  /// No description provided for @modeAyahTafsirQuote.
  ///
  /// In en, this message translates to:
  /// **'Ayah + Tafsir + Quote'**
  String get modeAyahTafsirQuote;

  /// No description provided for @modeQuoteAyah.
  ///
  /// In en, this message translates to:
  /// **'Quote + Ayah'**
  String get modeQuoteAyah;

  /// No description provided for @modeRandomDiscover.
  ///
  /// In en, this message translates to:
  /// **'Random Discover'**
  String get modeRandomDiscover;

  /// No description provided for @relatedQuoteHeading.
  ///
  /// In en, this message translates to:
  /// **'Verified Quote Related in Meaning'**
  String get relatedQuoteHeading;

  /// No description provided for @relationReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Why it relates'**
  String get relationReasonLabel;

  /// No description provided for @humanQuoteDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Editorially verified saying — not scripture'**
  String get humanQuoteDisclaimer;

  /// No description provided for @additionalRelatedHeading.
  ///
  /// In en, this message translates to:
  /// **'More Related in This Topic'**
  String get additionalRelatedHeading;

  /// No description provided for @saveShareScopeTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose Save or Share Scope'**
  String get saveShareScopeTitle;

  /// No description provided for @scopeAyahOnly.
  ///
  /// In en, this message translates to:
  /// **'Ayah only'**
  String get scopeAyahOnly;

  /// No description provided for @scopeAyahAndTafsir.
  ///
  /// In en, this message translates to:
  /// **'Ayah with Tafsir'**
  String get scopeAyahAndTafsir;

  /// No description provided for @scopeAyahAndQuote.
  ///
  /// In en, this message translates to:
  /// **'Ayah with Related Quote'**
  String get scopeAyahAndQuote;

  /// No description provided for @scopeAllTogether.
  ///
  /// In en, this message translates to:
  /// **'Ayah, Tafsir & Related Quote together'**
  String get scopeAllTogether;

  /// No description provided for @dailyReflectionBadge.
  ///
  /// In en, this message translates to:
  /// **'Daily Ayah & Tafsir'**
  String get dailyReflectionBadge;

  /// No description provided for @hadithGradeLabel.
  ///
  /// In en, this message translates to:
  /// **'Grade'**
  String get hadithGradeLabel;

  /// No description provided for @hadithUnverifiedGrade.
  ///
  /// In en, this message translates to:
  /// **'Grade not verified'**
  String get hadithUnverifiedGrade;

  /// No description provided for @dhikrRepeatLabel.
  ///
  /// In en, this message translates to:
  /// **'Established Count'**
  String get dhikrRepeatLabel;

  /// No description provided for @inlineTafsirHeading.
  ///
  /// In en, this message translates to:
  /// **'Tafsir'**
  String get inlineTafsirHeading;

  /// No description provided for @noInlineTafsirNotice.
  ///
  /// In en, this message translates to:
  /// **'No verified Tafsir is recorded for this Ayah yet.'**
  String get noInlineTafsirNotice;

  /// No description provided for @hadithLibrarySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Browse graded Hadiths with Arabic/English text & explanations'**
  String get hadithLibrarySubtitle;

  /// No description provided for @hadithSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search Hadith text, title, narrator, or takhrij...'**
  String get hadithSearchHint;

  /// No description provided for @hadithFilterAllBooks.
  ///
  /// In en, this message translates to:
  /// **'All Books'**
  String get hadithFilterAllBooks;

  /// No description provided for @hadithFilterAllGrades.
  ///
  /// In en, this message translates to:
  /// **'All Grades'**
  String get hadithFilterAllGrades;

  /// No description provided for @hadithFilterSahih.
  ///
  /// In en, this message translates to:
  /// **'Sahih (Authentic)'**
  String get hadithFilterSahih;

  /// No description provided for @hadithFilterHasan.
  ///
  /// In en, this message translates to:
  /// **'Hasan (Sound)'**
  String get hadithFilterHasan;

  /// No description provided for @hadithFilterFavorites.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get hadithFilterFavorites;

  /// No description provided for @hadithNarratorLabel.
  ///
  /// In en, this message translates to:
  /// **'Narrator'**
  String get hadithNarratorLabel;

  /// No description provided for @hadithTakhrijLabel.
  ///
  /// In en, this message translates to:
  /// **'Takhrij & Attribution'**
  String get hadithTakhrijLabel;

  /// No description provided for @hadithExplanationLabel.
  ///
  /// In en, this message translates to:
  /// **'Explanation'**
  String get hadithExplanationLabel;

  /// No description provided for @hadithDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Hadith Details'**
  String get hadithDetailsTitle;

  /// No description provided for @hadithBilingualLabel.
  ///
  /// In en, this message translates to:
  /// **'AR + EN'**
  String get hadithBilingualLabel;

  /// No description provided for @hadithNoResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'No matching Hadiths found'**
  String get hadithNoResultsTitle;

  /// No description provided for @hadithNoResultsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Try another Arabic or English keyword or clear filters.'**
  String get hadithNoResultsSubtitle;

  /// No description provided for @wisdomVerifiedPrimary.
  ///
  /// In en, this message translates to:
  /// **'Verified Primary Source'**
  String get wisdomVerifiedPrimary;

  /// No description provided for @wisdomAttributedCited.
  ///
  /// In en, this message translates to:
  /// **'Attributed (Cited Reference)'**
  String get wisdomAttributedCited;

  /// No description provided for @searchLanguageFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All Languages'**
  String get searchLanguageFilterAll;

  /// No description provided for @searchLanguageFilterHindi.
  ///
  /// In en, this message translates to:
  /// **'हिन्दी (Hindi)'**
  String get searchLanguageFilterHindi;

  /// No description provided for @availableInDiscoveryBadge.
  ///
  /// In en, this message translates to:
  /// **'Active in Discovery'**
  String get availableInDiscoveryBadge;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
