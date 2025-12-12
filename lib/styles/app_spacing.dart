// lib/styles/app_spacing.dart
import 'package:flutter/material.dart';

abstract class AppSpacing {
  // Valores Estándar de Espaciado (basados en una escala de 8, un estándar de diseño)
  static const double s = 8.0; // Small
  static const double m = 16.0; // Medium (el más común)
  static const double l = 24.0; // Large
  static const double xl = 32.0; // Extra Large

  // Padding
  static const EdgeInsets paddingAllS = EdgeInsets.all(s);
  static const EdgeInsets paddingAllM = EdgeInsets.all(m);

  // Padding Simétrico (Horizontal/Vertical)
  static const EdgeInsets paddingH = EdgeInsets.symmetric(horizontal: m);
  static const EdgeInsets paddingV = EdgeInsets.symmetric(vertical: m);

  // SizedBox (para añadir espacios verticales u horizontales)
  static const Widget vSpaceS = SizedBox(height: s);
  static const Widget vSpaceM = SizedBox(height: m);
  static const Widget hSpaceS = SizedBox(width: s);
}
