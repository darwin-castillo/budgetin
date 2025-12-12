// lib/styles/app_text_styles.dart
import 'package:flutter/material.dart';

import 'app_colors.dart'; // Importamos la clase de colores

abstract class AppTextStyles {
  // Configuración base de la fuente (puedes cambiar 'Roboto' por tu fuente personalizada)
  static const String _fontFamily = 'Roboto'; // O la fuente que uses

  // --- 1. HEADINGS (Títulos) ---

  static const TextStyle heading1 = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.textDark,
  );

  static const TextStyle heading2 = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 22,
    fontWeight: FontWeight.w700, // Semi-bold
    color: AppColors.textDark,
  );

  // --- 2. SUBTITLES (Subtítulos) ---

  static const TextStyle subtitle = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w500, // Medium
    color: AppColors.textDark,
  );

  // --- 3. BODY (Cuerpo de Texto) ---

  static const TextStyle bodyRegular = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: AppColors.textDark,
  );

  static const TextStyle bodySmall = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: AppColors.textLight,
  );

  // --- 4. TEXTOS DE ÉNFASIS Y UTILIDAD ---

  static TextStyle linkText = bodyRegular.copyWith(
    color: AppColors.primary,
    decoration: TextDecoration.underline,
  );

  static TextStyle errorText = bodySmall.copyWith(color: AppColors.error);
}
