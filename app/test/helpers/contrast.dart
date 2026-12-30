import 'dart:math';
import 'dart:ui';

/// The WCAG contrast ratio between two opaque colors, from 1 to 21.
///
/// The order of the arguments does not matter. Alpha is ignored.
double contrastRatio(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  return (max(la, lb) + 0.05) / (min(la, lb) + 0.05);
}
