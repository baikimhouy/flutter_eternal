import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colors.dart';

class AppStyles {
  // Text styles
  static TextStyle get heading1 => GoogleFonts.poppins(
      fontSize: 28, fontWeight: FontWeight.w700, color: AppColors.textDark);

  static TextStyle get heading2 => GoogleFonts.poppins(
      fontSize: 22, fontWeight: FontWeight.w600, color: AppColors.textDark);

  static TextStyle get heading3 => GoogleFonts.poppins(
      fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textDark);

  static TextStyle get bodyLarge => GoogleFonts.poppins(
      fontSize: 16, fontWeight: FontWeight.w400, color: AppColors.textDark);

  static TextStyle get bodyMedium => GoogleFonts.poppins(
      fontSize: 14, fontWeight: FontWeight.w400, color: AppColors.textDark);

  static TextStyle get bodySmall => GoogleFonts.poppins(
      fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.textGrey);

  static TextStyle get label => GoogleFonts.poppins(
      fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.textDark);

  static TextStyle get buttonText => GoogleFonts.poppins(
      fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.white);

  // Decorations
  static BoxDecoration get card => BoxDecoration(
    color: AppColors.cardBg,
    borderRadius: BorderRadius.circular(16),
    border: Border.all(color: AppColors.border),
  );

  static BoxDecoration get pinkCard => BoxDecoration(
    color: AppColors.surface,
    borderRadius: BorderRadius.circular(16),
  );

  // Spacing
  static const double paddingS  = 8.0;
  static const double paddingM  = 16.0;
  static const double paddingL  = 24.0;
  static const double radiusS   = 8.0;
  static const double radiusM   = 14.0;
  static const double radiusL   = 20.0;
  static const double radiusXL  = 30.0;
}
