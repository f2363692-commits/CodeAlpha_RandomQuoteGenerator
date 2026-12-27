import 'package:flutter/material.dart';

/// Maps database category icon identifiers to Material icons.
IconData iconForCategory(String iconKey) {
  return switch (iconKey) {
    'bolt' => Icons.bolt_rounded,
    'emoji_events' => Icons.emoji_events_outlined,
    'spa' => Icons.spa_outlined,
    'auto_awesome' => Icons.auto_awesome_outlined,
    'school' => Icons.school_outlined,
    'flag' => Icons.flag_outlined,
    'wb_sunny' => Icons.wb_sunny_outlined,
    'science' => Icons.science_outlined,
    'group' => Icons.group_outlined,
    'palette' => Icons.palette_outlined,
    'psychology' => Icons.psychology_outlined,
    'menu_book' => Icons.menu_book_outlined,
    'favorite' => Icons.favorite_outline_rounded,
    'shield' => Icons.shield_outlined,
    'hourglass_empty' => Icons.hourglass_empty_rounded,
    'balance' => Icons.balance_outlined,
    'self_improvement' => Icons.self_improvement_outlined,
    'history_edu' => Icons.history_edu_outlined,
    'format_quote' => Icons.format_quote_rounded,
    _ => Icons.format_quote_rounded,
  };
}
