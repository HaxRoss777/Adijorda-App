import 'package:adijorda/src/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract class FontStyles {
  static final TextTheme textTheme = GoogleFonts.nunitoTextTheme();

  static final largeFontWeight = GoogleFonts.nunito(
    fontWeight: FontWeight.bold,
    fontSize: 24,
    color: AppColors.primary,
  );
  static final mediumFontWeight = GoogleFonts.nunito(
    fontWeight: FontWeight.bold,
    fontSize: 20,
    color: AppColors.primary,
  );
  static final smallFontWeight = GoogleFonts.nunito(
    fontWeight: FontWeight.bold,
    fontSize: 16,
    color: AppColors.primary,
  );

  static final large = GoogleFonts.nunito(
    fontWeight: FontWeight.w600,
    fontSize: 24,
    color: AppColors.primary,
  );
  static final medium = GoogleFonts.nunito(
    fontWeight: FontWeight.w600,
    fontSize: 20,
    color: AppColors.primary,
  );
  static final small = GoogleFonts.nunito(
    fontWeight: FontWeight.w600,
    fontSize: 16,
    color: AppColors.primary,
  );
}
