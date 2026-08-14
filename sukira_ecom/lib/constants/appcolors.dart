import 'package:flutter/material.dart';

/// Central color tokens for the Sukira beauty & cosmetics app.
///
/// NOTE ON MIGRATION:
/// The original fields (primaryBlue, darkText, gold, teal, softYellow,
/// lightBlue, lightBackground) are kept below so every screen that already
/// references them keeps compiling. New premium tokens are added alongside.
/// As each screen is redesigned (Priority 2), it should move from the old
/// fields to the new semantic tokens (primary, background, surface, etc.)
/// and the old fields can eventually be removed.
class AppColors {
  AppColors._();

  // ---------------------------------------------------------------------
  // NEW — Premium beauty/cosmetics design tokens
  // ---------------------------------------------------------------------

  /// Muted rosewood — primary brand color. Feminine without being loud.
  static const Color primary = Color(0xFFB76E79);
  static const Color primaryDark = Color(0xFF8C4A56);
  static const Color primaryLight = Color(0xFFE8C4CA);

  /// Warm muted gold — secondary/accent color for highlights, badges, offers.
  static const Color secondary = Color(0xFFC9A227);
  static const Color secondaryLight = Color(0xFFF0E0A8);

  /// Warm off-white background — softer than stark white, feels premium.
  static const Color background = Color(0xFFFBF6F3);

  /// Card/surface color, sits on top of [background].
  static const Color surface = Color(0xFFFFFFFF);

  /// Elevated/alt surface (e.g. chips, subtle fills).
  static const Color surfaceAlt = Color(0xFFF5EAE7);

  static const Color textPrimary = Color(0xFF241019);
  static const Color textSecondary = Color(0xFF8C7B80);
  static const Color textTertiary = Color(0xFFB6A9AC);
  static const Color textOnDark = Color(0xFFFFFFFF);

  static const Color border = Color(0xFFEFE1E0);
  static const Color divider = Color(0xFFF0E5E3);

  static const Color success = Color(0xFF2E7D50);
  static const Color successBg = Color(0xFFE3F3E9);
  static const Color warning = Color(0xFFB8791A);
  static const Color warningBg = Color(0xFFFBEFDC);
  static const Color error = Color(0xFFC1443C);
  static const Color errorBg = Color(0xFFF9E4E2);

  static const Color star = Color(0xFFE0A93A);
  static const Color wishlist = Color(0xFFC65C6E);

  /// Near-black, used for primary CTAs/footer — matches the existing app's
  /// black buttons, kept intentionally for continuity with current UI.
  static const Color ctaBlack = Color(0xFF1A1214);

  // ---------------------------------------------------------------------
  // DARK THEME tokens
  // ---------------------------------------------------------------------
  static const Color backgroundDark = Color(0xFF171112);
  static const Color surfaceDark = Color(0xFF241A1C);
  static const Color surfaceAltDark = Color(0xFF2E2224);
  static const Color textPrimaryDark = Color(0xFFF5EDEE);
  static const Color textSecondaryDark = Color(0xFFB6A6A9);
  static const Color borderDark = Color(0xFF3A2C2F);

  // ---------------------------------------------------------------------
  // LEGACY — kept for backward compatibility with existing screens.
  // Do not use these in new code; use the tokens above instead.
  // ---------------------------------------------------------------------
  static const primaryBlue = Color(0xFF3E7BF2);
  static const darkText = Color(0xFF2B1E23);
  static const gold = Color(0xFFF4B000);
  static const teal = Color(0xFF49C0A3);
  static const softYellow = Color(0xFFF2DF49);
  static const lightBlue = Color(0xFFA9CBE8);
  static const lightBackground = Color(0xFFF2F2F2);
}
