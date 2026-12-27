import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/core/database/islamic/islamic_database.dart';
import 'package:quotely/features/islamic_library/domain/islamic_models.dart';

/// All 7 verified content sections participating in Quotely's unified random
/// discovery engine.
enum DiscoverySection {
  quranWithTafsir,
  quranTafsirRelatedQuote,
  hadith,
  islamicWisdom,
  adhkar,
  generalQuote,
  thematicBundle,
}

/// The 5 user-selectable display modes for integrated Quran / Tafsir / Quote cards.
enum ReflectionDisplayMode {
  ayahAndTafsir,
  ayahAndQuote,
  ayahTafsirAndQuote,
  quoteAndAyah,
  randomDiscover,
}

/// The 4 granular save / share scopes for linked Quran reflections.
enum SaveShareScope { ayahOnly, ayahAndTafsir, ayahAndQuote, allTogether }

/// A verified classical saying or quote editorially linked to a Quranic Ayah,
/// strictly carrying its speaker, source book, verification status, and meaning-based reason.
class RelatedQuoteItem {
  const RelatedQuoteItem({
    required this.linkId,
    required this.targetType,
    required this.targetId,
    required this.textAr,
    required this.speakerAr,
    required this.sourceAr,
    required this.attributionStatus,
    required this.relationReasonAr,
    required this.relationReasonEn,
    this.topic,
  });

  final int linkId;
  final String targetType; // wisdom | quote
  final int targetId;
  final String textAr;
  final String speakerAr;
  final String sourceAr;
  final String attributionStatus;
  final String relationReasonAr;
  final String relationReasonEn;
  final IslamicTopic? topic;
}

/// A verified Prophetic Hadith linked by shared theme to a Quranic Ayah.
class RelatedHadithItem {
  const RelatedHadithItem({
    required this.hadith,
    required this.book,
    required this.gradings,
    required this.relationReasonAr,
    required this.relationReasonEn,
    this.topic,
  });

  final HadithEntry hadith;
  final HadithBook book;
  final List<HadithGrading> gradings;
  final String relationReasonAr;
  final String relationReasonEn;
  final IslamicTopic? topic;
}

/// Another Quranic Ayah linked by shared theme.
class RelatedVerseItem {
  const RelatedVerseItem({
    required this.surah,
    required this.verse,
    required this.relationReasonAr,
    required this.relationReasonEn,
    this.topic,
  });

  final QuranSurah surah;
  final QuranVerse verse;
  final String relationReasonAr;
  final String relationReasonEn;
  final IslamicTopic? topic;
}

/// Complete integrated unit: Ayah + its exact Tafsir(s) + verified related
/// quotes/wisdom + additional related Hadiths & Ayat in the same topic.
class LinkedReflectionBundle {
  const LinkedReflectionBundle({
    required this.pair,
    this.primaryTopic,
    this.relatedQuotes = const [],
    this.relatedHadiths = const [],
    this.relatedVerses = const [],
  });

  final AyahWithTafsirPair pair;
  final IslamicTopic? primaryTopic;
  final List<RelatedQuoteItem> relatedQuotes;
  final List<RelatedHadithItem> relatedHadiths;
  final List<RelatedVerseItem> relatedVerses;

  bool get hasRelatedQuotes => relatedQuotes.isNotEmpty;
  bool get hasAdditionalRelated =>
      relatedHadiths.isNotEmpty || relatedVerses.isNotEmpty;

  LinkedReflectionBundle copyWith({AyahWithTafsirPair? pair}) {
    return LinkedReflectionBundle(
      pair: pair ?? this.pair,
      primaryTopic: primaryTopic,
      relatedQuotes: relatedQuotes,
      relatedHadiths: relatedHadiths,
      relatedVerses: relatedVerses,
    );
  }
}

/// Verified Hadith card payload with book, gradings, and explanations.
class HadithDiscoveryData {
  const HadithDiscoveryData({
    required this.hadith,
    required this.book,
    required this.gradings,
    required this.explanations,
    required this.isFavorite,
  });

  final HadithEntry hadith;
  final HadithBook book;
  final List<HadithGrading> gradings;
  final List<HadithExplanation> explanations;
  final bool isFavorite;

  HadithDiscoveryData copyWith({bool? isFavorite}) {
    return HadithDiscoveryData(
      hadith: hadith,
      book: book,
      gradings: gradings,
      explanations: explanations,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}

/// Verified Islamic Wisdom card payload.
class WisdomDiscoveryData {
  const WisdomDiscoveryData({
    required this.saying,
    required this.category,
    required this.isFavorite,
  });

  final IslamicSaying saying;
  final IslamicWisdomCategory category;
  final bool isFavorite;

  WisdomDiscoveryData copyWith({bool? isFavorite}) {
    return WisdomDiscoveryData(
      saying: saying,
      category: category,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}

/// Verified Adhkar & Dua card payload.
class DhikrDiscoveryData {
  const DhikrDiscoveryData({
    required this.dhikr,
    required this.category,
    required this.isFavorite,
  });

  final AdhkarEntry dhikr;
  final AdhkarCategory category;
  final bool isFavorite;

  DhikrDiscoveryData copyWith({bool? isFavorite}) {
    return DhikrDiscoveryData(
      dhikr: dhikr,
      category: category,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}

/// Dynamic discovery item returned by [UnifiedDiscoveryService] for any of the
/// 7 verified sections.
class UnifiedDiscoveryItem {
  const UnifiedDiscoveryItem({
    required this.section,
    required this.uniqueKey,
    this.reflection,
    this.hadith,
    this.wisdom,
    this.dhikr,
    this.generalQuote,
  });

  final DiscoverySection section;
  final String uniqueKey;
  final LinkedReflectionBundle? reflection;
  final HadithDiscoveryData? hadith;
  final WisdomDiscoveryData? wisdom;
  final DhikrDiscoveryData? dhikr;
  final QuoteWithDetails? generalQuote;
}
