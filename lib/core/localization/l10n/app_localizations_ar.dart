// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'Quotely';

  @override
  String get appTagline => 'حكمةٌ مختارة بلغتين';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navDiscover => 'استكشف';

  @override
  String get navSearch => 'البحث';

  @override
  String get navFavorites => 'المفضلة';

  @override
  String get navLibrary => 'مكتبتي';

  @override
  String get dailyQuoteBadge => 'اقتباس اليوم';

  @override
  String get featuredQuoteLabel => 'مختارات عشوائية';

  @override
  String get newQuote => 'اقتباس جديد';

  @override
  String get copyQuote => 'نسخ';

  @override
  String get shareQuote => 'مشاركة';

  @override
  String get favoriteAdd => 'إضافة للمفضلة';

  @override
  String get favoriteRemove => 'إزالة من المفضلة';

  @override
  String get favoriteAdded => 'تم الحفظ في المفضلة';

  @override
  String get favoriteRemoved => 'تمت الإزالة من المفضلة';

  @override
  String get undo => 'تراجع';

  @override
  String get copiedToClipboard => 'تم نسخ الاقتباس إلى الحافظة';

  @override
  String get originalTextLabel => 'النص الأصلي';

  @override
  String get translationLabel => 'الترجمة';

  @override
  String get languageLabel => 'اللغة';

  @override
  String get switchToArabic => 'العربية';

  @override
  String get switchToEnglish => 'English';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get themeSystem => 'النظام';

  @override
  String get displayModeLabel => 'وضع العرض';

  @override
  String get displayModeSelectedLanguage => 'لغة التطبيق فقط';

  @override
  String get displayModeTranslationOnly => 'الترجمة فقط';

  @override
  String get displayModeOriginalAndTranslation => 'الأصل + الترجمة';

  @override
  String get attributionVerified => 'تحريري موثّق';

  @override
  String get attributionAttributed => 'منسوب';

  @override
  String get attributionTraditional => 'مأثور تراثي';

  @override
  String get attributionPersonal => 'ملاحظة شخصية';

  @override
  String get attributionUnverified => 'شخصي · نسبة غير موثقة';

  @override
  String get offlineReady => 'مكتبة دون اتصال';

  @override
  String quotesCountLabel(int count) {
    return '$count اقتباس مُراجع';
  }

  @override
  String get emptyQuotesTitle => 'لا توجد اقتباسات متاحة حالياً';

  @override
  String get emptyQuotesSubtitle =>
      'لم يتم العثور على اقتباسات صالحة للغة المختارة.';

  @override
  String get errorLoadingQuotes => 'تعذّر تحميل الاقتباسات';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get sourceLabel => 'المصدر';

  @override
  String get discoverTitle => 'استكشف';

  @override
  String get discoverSubtitle => 'تصفّح حكماً موثّقة عبر 15 تصنيفاً معرفياً';

  @override
  String get featuredEditorialSection => 'مختارات تحريرية موثّقة';

  @override
  String get categoriesSection => 'التصنيفات';

  @override
  String categoryQuotesCount(int count) {
    return '$count اقتباس';
  }

  @override
  String get searchTitle => 'البحث';

  @override
  String get searchHint => 'ابحث في النص أو المؤلف أو التصنيف...';

  @override
  String searchResultsCount(int count) {
    return '$count نتيجة';
  }

  @override
  String get searchEmptyPromptTitle => 'ابحث في المكتبة المحلية';

  @override
  String get searchEmptyPromptSubtitle =>
      'اكتب بالعربية أو الإنجليزية أو كليهما للبحث في الاقتباسات والمؤلفين والتصنيفات.';

  @override
  String get searchNoResultsTitle => 'لا توجد نتائج مطابقة';

  @override
  String get searchNoResultsSubtitle =>
      'جرّب كلمة أخرى أو اسم مؤلف مختلف أو امسح الفلاتر النشطة.';

  @override
  String get filterAll => 'الكل';

  @override
  String get filterEditorial => 'تحريري';

  @override
  String get filterPersonal => 'شخصي';

  @override
  String get clearFilters => 'مسح الفلاتر';

  @override
  String get favoritesTitle => 'المفضلة';

  @override
  String get favoritesSearchHint => 'ابحث داخل المفضلة...';

  @override
  String get favoritesEmptyTitle => 'لا توجد اقتباسات محفوظة بعد';

  @override
  String get favoritesEmptySubtitle =>
      'اضغط على أيقونة القلب في أي اقتباس لحفظه في مجموعتك الخاصة.';

  @override
  String get libraryTitle => 'مكتبتي';

  @override
  String get tabMyQuotes => 'اقتباساتي';

  @override
  String get tabHistory => 'السجل';

  @override
  String get historyTitle => 'سجل المشاهدة';

  @override
  String get historyClear => 'مسح السجل';

  @override
  String get historyClearConfirmTitle => 'مسح سجل المشاهدة؟';

  @override
  String get historyClearConfirmBody =>
      'سيؤدي هذا إلى مسح سجل القراءة المحلي فقط، دون التأثير على المفضلة أو اقتباساتك الشخصية.';

  @override
  String get historyCleared => 'تم مسح سجل المشاهدة';

  @override
  String get historyEmptyTitle => 'لا يوجد سجل مشاهدة بعد';

  @override
  String get historyEmptySubtitle =>
      'الاقتباسات التي تتصفحها ستظهر هنا للعودة إليها بسهولة.';

  @override
  String get myQuotesEmptyTitle => 'لا توجد اقتباسات شخصية بعد';

  @override
  String get myQuotesEmptySubtitle =>
      'أضف تأملاتك أو اقتباساتك المفضلة واحتفظ بها محلياً دون اتصال.';

  @override
  String get addQuoteTitle => 'إضافة اقتباس شخصي';

  @override
  String get editQuoteTitle => 'تعديل اقتباس شخصي';

  @override
  String get addQuoteAction => 'إضافة اقتباس';

  @override
  String get save => 'حفظ';

  @override
  String get cancel => 'إلغاء';

  @override
  String get delete => 'حذف';

  @override
  String get edit => 'تعديل';

  @override
  String get quoteTextFieldLabel => 'نص الاقتباس *';

  @override
  String get quoteTextFieldHint => 'اكتب نص الاقتباس هنا...';

  @override
  String get quoteTextRequiredError => 'يرجى إدخال نص الاقتباس.';

  @override
  String get quoteLanguageLabel => 'اللغة الأصلية';

  @override
  String get categoryLabel => 'التصنيف *';

  @override
  String get authorOptionalLabel => 'المؤلف (اختياري)';

  @override
  String get authorOptionalHint => 'اتركه فارغاً لحفظه كملاحظة شخصية';

  @override
  String get authorUnverifiedNotice =>
      'تُصنّف نسب المؤلفين التي يضيفها المستخدم كمحتوى شخصي غير موثّق ولا تدخل ضمن المحتوى التحريري المعتمد.';

  @override
  String get translationOptionalLabel => 'ترجمة اختيارية';

  @override
  String get translationOptionalHint => 'أضف ترجمة عربية أو إنجليزية (اختياري)';

  @override
  String get deleteQuoteConfirmTitle => 'حذف الاقتباس الشخصي؟';

  @override
  String get deleteQuoteConfirmBody =>
      'سيتم حذف هذا الاقتباس الشخصي نهائياً من جهازك.';

  @override
  String get quoteSaved => 'تم حفظ الاقتباس الشخصي';

  @override
  String get quoteUpdated => 'تم تحديث الاقتباس الشخصي';

  @override
  String get quoteDeleted => 'تم حذف الاقتباس الشخصي';

  @override
  String get imageGeneratorTitle => 'استوديو صور الاقتباسات';

  @override
  String get imageTemplateLabel => 'قالب التصميم';

  @override
  String get saveImageAction => 'حفظ الصورة';

  @override
  String get shareImageAction => 'مشاركة الصورة';

  @override
  String get imageSavedSuccess => 'تم حفظ صورة الاقتباس محلياً';

  @override
  String get imageExportError => 'تعذّر تصدير صورة الاقتباس';

  @override
  String get createImageTooltip => 'إنشاء صورة';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get themeSectionTitle => 'المظهر';

  @override
  String get notificationsSectionTitle => 'التذكير اليومي';

  @override
  String get dailyNotificationToggleTitle => 'إشعار اقتباس اليوم';

  @override
  String get dailyNotificationToggleSubtitle =>
      'تذكير محلي اختياري يومياً على هذا الجهاز.';

  @override
  String get dailyNotificationTimeLabel => 'وقت التذكير';

  @override
  String get notificationPermissionDenied => 'تم رفض إذن الإشعارات.';

  @override
  String get aboutSectionTitle => 'عن التطبيق والخصوصية';

  @override
  String get aboutAppDescription =>
      'Quotely تطبيق اقتباسات ثنائي اللغة يعمل دون اتصال، يضم مكتبة مُراجعة من الحكم والأدب الكلاسيكي في الملكية العامة.';

  @override
  String get privacyTitle => 'الخصوصية أولاً';

  @override
  String get privacyDescription =>
      'لا يتطلب حساباً ولا يجمع بيانات شخصية؛ جميع المفضلة والسجل والاقتباسات الشخصية محفوظة محلياً على جهازك فقط.';

  @override
  String get islamicLibraryTitle => 'المكتبة الإسلامية';

  @override
  String get islamicLibrarySubtitle =>
      'القرآن الكريم وتفسير الآيات والمصادر الموثقة دون اتصال';

  @override
  String get islamicLibraryCardAction => 'فتح المكتبة';

  @override
  String get quranSectionTitle => 'القرآن الكريم';

  @override
  String get quranSectionSubtitle =>
      'تصفح السور بالرسم العثماني مع التفسير والبحث';

  @override
  String get tafsirSectionTitle => 'تفسير الآيات';

  @override
  String get tafsirSectionSubtitle =>
      'مصادر التفسير الموثقة والمفصولة عن النص القرآني';

  @override
  String get hadithSectionTitle => 'الأحاديث النبوية';

  @override
  String get wisdomSectionTitle => 'الحكم والأقوال الإسلامية';

  @override
  String get adhkarSectionTitle => 'الأذكار والأدعية';

  @override
  String get comingInNextPhase => 'قريباً في المرحلة القادمة';

  @override
  String get quranSurahsTitle => 'سور القرآن الكريم';

  @override
  String get quranSearchHint => 'ابحث باسم السورة أو نص الآية...';

  @override
  String get filterAllSurahs => 'الكل';

  @override
  String get filterAvailableSurahs => 'المتوفرة للقراءة';

  @override
  String get filterMeccan => 'مكية';

  @override
  String get filterMedinan => 'مدنية';

  @override
  String get revelationMeccan => 'مكية';

  @override
  String get revelationMedinan => 'مدنية';

  @override
  String get revelationDisputed => 'مختلف فيها';

  @override
  String get ayahCountLabel => 'آية';

  @override
  String get versesAvailableLabel => 'متوفرة';

  @override
  String get partialCorpusBannerTitle => 'حالة اكتمال المحتوى القرآني';

  @override
  String get partialCorpusBannerBody =>
      'تضم النسخة الأولية حالياً 59 آية موثقة بالرسم العثماني من أصل 6,236 آية. لا يتم توليد أي آيات مفقودة، ويمكن استيراد المصحف الكامل لاحقاً من مصدر رسمي معتمد.';

  @override
  String get surahNotYetImportedTitle => 'آيات هذه السورة غير مستوردة بعد';

  @override
  String get surahNotYetImportedBody =>
      'تم تسجيل بيانات السورة وترتيبها الرسمي فقط. التزاماً بسلامة النص القرآني، لا يتم عرض أو توليد آيات قبل استيرادها من مصدر رسمي معتمد.';

  @override
  String get surahPartialBanner =>
      'تتوفر حالياً آيات مختارة موثقة من هذه السورة فقط، مع عرض رقم كل آية الحقيقي دون إخفاء الفجوات.';

  @override
  String get jumpToAyahTitle => 'الانتقال إلى آية';

  @override
  String get jumpToAyahAction => 'انتقال';

  @override
  String get ayahNotAvailableInSurah =>
      'هذه الآية غير متوفرة حالياً في النسخة الأولية لهذه السورة.';

  @override
  String get previousSurah => 'السورة السابقة';

  @override
  String get nextSurah => 'السورة التالية';

  @override
  String get previousAyah => 'الآية السابقة';

  @override
  String get nextAyah => 'الآية التالية';

  @override
  String get ayahDetailsTitle => 'تفاصيل الآية';

  @override
  String get tafsirSelectionTitle => 'اختيار مصدر التفسير';

  @override
  String get tafsirDetailsTitle => 'تفسير الآية';

  @override
  String get readTafsirAction => 'التفسير';

  @override
  String get chooseTafsirSource => 'مصدر التفسير';

  @override
  String get tafsirSummaryBadge => 'ملخص تفسير موثق (ليس النص الكامل)';

  @override
  String get tafsirOriginalBadge => 'نص تفسير أصلي موثق';

  @override
  String get tafsirSummaryDisclaimer =>
      'تنبيه توثيق: هذا النص ملخص مختصر مستند إلى كتاب التفسير المذكور وليس النص الحرفي الكامل للكتاب.';

  @override
  String get noTafsirForAyahTitle => 'لا يتوفر تفسير مسجّل لهذه الآية حالياً';

  @override
  String get noTafsirForAyahBody =>
      'لم يتم استيراد تفسير لهذه الآية بعد. لا يتم إنشاء تفاسير تلقائية حفاظاً على الأمانة العلمية.';

  @override
  String get shareAyahAsImage => 'صورة الآية';

  @override
  String get savedAyatSection => 'الآيات المحفوظة';

  @override
  String get recentReadingSection => 'آخر ما قرأت';

  @override
  String get quranSearchResultsTitle => 'نتائج البحث في القرآن الكريم';

  @override
  String get noQuranSearchResults =>
      'لم يُعثر على آيات مطابقة ضمن الآيات المتوفرة حالياً.';

  @override
  String get juzLabel => 'الجزء';

  @override
  String get pageLabel => 'الصفحة';

  @override
  String get uthmaniScriptLabel => 'الرسم العثماني الأصلي';

  @override
  String get activeSourceBadge => 'مُفعّل';

  @override
  String get unifiedDiscoverySectionTitle => 'اكتشف من جميع الأقسام';

  @override
  String get sectionAllRandom => 'الكل (عشوائي)';

  @override
  String get sectionQuranTafsir => 'القرآن والتفسير';

  @override
  String get sectionQuranLinked => 'آية وتفسير واقتباس';

  @override
  String get sectionHadith => 'الأحاديث النبوية';

  @override
  String get sectionIslamicWisdom => 'حكم إسلامية';

  @override
  String get sectionAdhkar => 'أذكار وأدعية';

  @override
  String get sectionGeneralQuotes => 'اقتباسات Quotely';

  @override
  String get sectionThematicBundle => 'محتوى مترابط';

  @override
  String get anotherContentAction => 'محتوى آخر';

  @override
  String get anotherAyahAction => 'آية أخرى';

  @override
  String get anotherQuoteAction => 'اقتباس آخر';

  @override
  String get anotherTafsirAction => 'تفسير آخر';

  @override
  String get modeAyahTafsir => 'آية + تفسير';

  @override
  String get modeAyahQuote => 'آية + اقتباس';

  @override
  String get modeAyahTafsirQuote => 'آية + تفسير + اقتباس';

  @override
  String get modeQuoteAyah => 'اقتباس + آية';

  @override
  String get modeRandomDiscover => 'اكتشف عشوائياً';

  @override
  String get relatedQuoteHeading => 'اقتباس موثق مرتبط بمعنى الآية';

  @override
  String get relationReasonLabel => 'سبب الارتباط';

  @override
  String get humanQuoteDisclaimer => 'قول موثق تحريرياً — ليس نصاً شرعياً';

  @override
  String get additionalRelatedHeading => 'محتوى إضافي مرتبط بالموضوع';

  @override
  String get saveShareScopeTitle => 'اختر نطاق الحفظ أو المشاركة';

  @override
  String get scopeAyahOnly => 'الآية وحدها';

  @override
  String get scopeAyahAndTafsir => 'الآية مع تفسيرها';

  @override
  String get scopeAyahAndQuote => 'الآية مع اقتباسها المرتبط';

  @override
  String get scopeAllTogether => 'الآية والتفسير والاقتباس معاً';

  @override
  String get dailyReflectionBadge => 'آية اليوم مع تفسيرها';

  @override
  String get hadithGradeLabel => 'الدرجة';

  @override
  String get hadithUnverifiedGrade => 'لم يتم التحقق من الدرجة';

  @override
  String get dhikrRepeatLabel => 'التكرار الثابت';

  @override
  String get inlineTafsirHeading => 'التفسير';

  @override
  String get noInlineTafsirNotice => 'لم يتوفر تفسير موثق لهذه الآية بعد.';

  @override
  String get hadithLibrarySubtitle =>
      'تصفح الأحاديث بدرجاتها وتخريجها وشرحها بالعربية والإنجليزية';

  @override
  String get hadithSearchHint => 'ابحث في متن الحديث أو الراوي أو التخريج...';

  @override
  String get hadithFilterAllBooks => 'كل الكتب';

  @override
  String get hadithFilterAllGrades => 'كل الدرجات';

  @override
  String get hadithFilterSahih => 'صحيح';

  @override
  String get hadithFilterHasan => 'حسن';

  @override
  String get hadithFilterFavorites => 'المحفوظة';

  @override
  String get hadithNarratorLabel => 'الراوي';

  @override
  String get hadithTakhrijLabel => 'التخريج والمصدر';

  @override
  String get hadithExplanationLabel => 'الشرح والبيان';

  @override
  String get hadithDetailsTitle => 'تفاصيل الحديث';

  @override
  String get hadithBilingualLabel => 'عربي + EN';

  @override
  String get hadithNoResultsTitle => 'لا توجد أحاديث مطابقة';

  @override
  String get hadithNoResultsSubtitle =>
      'جرّب كلمة عربية أو إنجليزية أخرى أو امسح عوامل التصفية.';

  @override
  String get wisdomVerifiedPrimary => 'موثق من المصدر الأصلي';

  @override
  String get wisdomAttributedCited => 'منسوب — بمصدر مذكور';

  @override
  String get searchLanguageFilterAll => 'كل اللغات';

  @override
  String get searchLanguageFilterHindi => 'हिन्दी (الهندية)';

  @override
  String get availableInDiscoveryBadge => 'متاح عبر الاكتشاف الموحد';
}
