import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_color.dart';

class AppTextStyles {
  static const String fontFamily = 'Sen';

  static const TextStyle title = TextStyle(
    fontFamily: fontFamily,
    fontSize: 20,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
  );

  static const TextStyle body = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
  );

  static const TextStyle searchText = TextStyle(
    fontFamily: fontFamily,
    fontSize: 17,
    fontWeight: FontWeight.w400,
    color: AppColors.primary,
  );

  static const TextStyle chip = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.primary,
    letterSpacing: -0.33,
  );
  static TextStyle categoryText = GoogleFonts.sen(
    fontSize: 14,
    color: AppColors.textColor,
  );

  static TextStyle price = GoogleFonts.sen(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: AppColors.darkGrey,
  );

  static TextStyle itemTitle = GoogleFonts.sen(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: AppColors.textColor,
  );

  static TextStyle itemSubtitle = GoogleFonts.sen(
    fontSize: 13,
    color: AppColors.secondaryText,
  );

  static TextStyle heading = GoogleFonts.sen(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.textColor,
  );
}
