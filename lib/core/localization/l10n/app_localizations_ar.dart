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
}
