import 'package:flutter/material.dart';

/// Two consistent shadow presets, replacing the varying
/// blur/opacity/offset combinations used per-screen in the original code.
class AppShadows {
  AppShadows._();

  /// Subtle elevation for cards sitting on the background.
  static List<BoxShadow> card = [
    BoxShadow(
      color: Colors.black.withOpacity(0.06),
      blurRadius: 16,
      offset: const Offset(0, 6),
    ),
  ];

  /// Stronger elevation for floating elements (FABs, sticky bars, sheets).
  static List<BoxShadow> floating = [
    BoxShadow(
      color: Colors.black.withOpacity(0.12),
      blurRadius: 24,
      offset: const Offset(0, 10),
    ),
  ];
}
