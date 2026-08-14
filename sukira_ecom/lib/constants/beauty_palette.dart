import 'package:flutter/material.dart';

/// A small, focused palette layered on top of your existing [AppColors].
///
/// Beauty/cosmetics shoppers respond to warm, soft, "editorial" colors —
/// ivory backgrounds, a muted rose/gold accent, and near-black (not pure
/// black) text. This avoids the generic blue-accented marketplace look.
///
/// Suggestion: fold these into your real `AppColors` class once approved,
/// e.g. `AppColors.roseGold`, `AppColors.ivory`, etc. Kept separate here so
/// this redesign doesn't require touching files that weren't shared.
class BeautyPalette {
  BeautyPalette._();

  static const Color ivory = Color(0xFFFBF6F1);
  static const Color blush = Color(0xFFF6E7E4);
  static const Color roseGold = Color(0xFFC79A8B);
  static const Color roseGoldDark = Color(0xFFA97C6D);
  static const Color charcoal = Color(0xFF2B2622);
  static const Color charcoalSoft = Color(0xFF6E655F);
  static const Color gold = Color(0xFFCBA45B);
  static const Color cardBorder = Color(0xFFEDE2DB);
  static const Color success = Color(0xFF6E8F6B);
  static const Color sale = Color(0xFFB5533C);

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFEFDCD4), Color(0xFFF8EFE9)],
  );

  static List<BoxShadow> cardShadow = [
    BoxShadow(
      color: charcoal.withOpacity(0.06),
      blurRadius: 18,
      offset: const Offset(0, 8),
    ),
  ];
}
