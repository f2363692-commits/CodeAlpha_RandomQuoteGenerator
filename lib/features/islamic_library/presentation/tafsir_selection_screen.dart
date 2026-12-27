import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:quotely/core/localization/l10n/app_localizations.dart';
import 'package:quotely/features/islamic_library/presentation/islamic_library_providers.dart';
import 'package:quotely/features/islamic_library/presentation/widgets/islamic_editorial_widgets.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';

/// Screen 5 of Phase 3: Tafsir Source Selection Screen.
///
/// Lists every verified Tafsir source registered in `islamic_library.db`,
/// displays scholar & book title, and clearly badges summary editions so a
/// concise summary is never misrepresented as the full verbatim book.
class TafsirSelectionScreen extends ConsumerWidget {
  const TafsirSelectionScreen({super.key, this.surahId, this.ayahNumber});

  final int? surahId;
  final int? ayahNumber;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final isArabic = ref.watch(appSettingsProvider).isArabic;
    final sourcesAsync = ref.watch(allTafsirSourcesProvider);
    final selectedId = ref.watch(selectedTafsirSourceIdProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.tafsirSelectionTitle,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
            color: scheme.primary,
          ),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: sourcesAsync.when(
              loading: () =>
                  const Center(child: CircularProgressIndicator.adaptive()),
              error: (_, _) => Center(child: Text(l10n.errorLoadingQuotes)),
              data: (sources) {
                if (sources.isEmpty) {
                  return Padding(
                    padding: const EdgeInsets.all(20),
                    child: IslamicTransparencyBanner(
                      icon: Icons.library_books_outlined,
                      title: l10n.noTafsirForAyahTitle,
                      body: l10n.noTafsirForAyahBody,
                    ),
                  );
                }

                final effectiveSelected = selectedId ?? sources.first.id;

                return ListView(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
                  physics: const BouncingScrollPhysics(),
                  children: [
                    IslamicTransparencyBanner(
                      icon: Icons.verified_outlined,
                      title: l10n.tafsirSectionTitle,
                      body: l10n.tafsirSummaryDisclaimer,
                    ),
                    const SizedBox(height: 16),
                    ...sources.map((src) {
                      final isSelected = effectiveSelected == src.id;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Card(
                          key: Key('tafsir_source_card_${src.id}'),
                          margin: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(22),
                            side: BorderSide(
                              color: isSelected
                                  ? scheme.primary
                                  : scheme.outline,
                              width: isSelected ? 1.8 : 1,
                            ),
                          ),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(22),
                            onTap: () {
                              ref
                                  .read(selectedTafsirSourceIdProvider.notifier)
                                  .state = src
                                  .id;
                              if (surahId != null && ayahNumber != null) {
                                context.pushReplacement(
                                  '/islamic-library/tafsir/$surahId/$ayahNumber?sourceId=${src.id}',
                                );
                              } else {
                                // Open a sample verified Tafsir entry (Ayat al-Kursi 2:255)
                                // or let user browse from Surah Al-Fatihah 1:1.
                                context.push(
                                  '/islamic-library/tafsir/2/255?sourceId=${src.id}',
                                );
                              }
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(18),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          isArabic ? src.nameAr : src.nameEn,
                                          style: theme.textTheme.titleMedium
                                              ?.copyWith(
                                                fontWeight: FontWeight.w800,
                                                color: scheme.primary,
                                              ),
                                        ),
                                      ),
                                      if (isSelected)
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: scheme.primary.withValues(
                                              alpha: 0.14,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              999,
                                            ),
                                          ),
                                          child: Text(
                                            l10n.activeSourceBadge,
                                            style: theme.textTheme.labelMedium
                                                ?.copyWith(
                                                  color: scheme.primary,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                          ),
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    isArabic
                                        ? '${src.bookTitleAr} — ${src.scholarAr}'
                                        : '${src.bookTitleAr} — ${src.scholarEn}',
                                    style: theme.textTheme.bodyMedium,
                                  ),
                                  const SizedBox(height: 10),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      color: scheme.secondary.withValues(
                                        alpha: 0.12,
                                      ),
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                    child: Text(
                                      src.isSummary
                                          ? l10n.tafsirSummaryBadge
                                          : l10n.tafsirOriginalBadge,
                                      style: theme.textTheme.labelMedium
                                          ?.copyWith(
                                            color: scheme.secondary,
                                            fontWeight: FontWeight.w700,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
