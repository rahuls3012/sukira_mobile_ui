import 'package:flutter/material.dart';

/// Consistent border-radius scale, replacing the 4–30px mix of ad hoc
/// values used across the original cards/buttons/inputs.
class AppRadius {
  AppRadius._();

  static const double sm = 10;
  static const double md = 16;
  static const double lg = 22;
  static const double xl = 28;
  static const double pill = 999;

  static BorderRadius get smBR => BorderRadius.circular(sm);
  static BorderRadius get mdBR => BorderRadius.circular(md);
  static BorderRadius get lgBR => BorderRadius.circular(lg);
  static BorderRadius get xlBR => BorderRadius.circular(xl);
  static BorderRadius get pillBR => BorderRadius.circular(pill);
}
