import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_color.dart';

class AppTextStyles {
  static const String fontFamily = 'Sen';

  static const TextStyle titleCart = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: Colors.white,
    fontFamily: fontFamily,
  );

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
  static const TextStyle editButton = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: AppColors.primary,
    fontFamily: fontFamily,
  );

  static const TextStyle itemPrice = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: Colors.white,
    fontFamily: fontFamily,
  );

  static const TextStyle itemSize = TextStyle(
    fontSize: 18,
    color: AppColors.whiteOpacity50,
    fontFamily: fontFamily,
  );

  static const TextStyle quantity = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: Colors.white,
    fontFamily: fontFamily,
  );

  static const TextStyle sectionTitle = TextStyle(
    fontSize: 14,
    color: AppColors.secondaryText,
    fontFamily: fontFamily,
  );

  static const TextStyle address = TextStyle(
    fontSize: 16,
    color: AppColors.darkGrey,
    fontFamily: fontFamily,
  );

  static const TextStyle total = TextStyle(
    fontSize: 30,
    color: AppColors.darkGrey,
    fontFamily: fontFamily,
  );

  static const TextStyle placeOrder = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: Colors.white,
    fontFamily: fontFamily,
  );

  static const TextStyle itemTitleCart = TextStyle(
    fontSize: 18,
    color: Colors.white,
    fontFamily: fontFamily,
  );

  static const TextStyle titleOrder = TextStyle(
    fontFamily: fontFamily,
    fontSize: 17,
    fontWeight: FontWeight.w700,
    color: AppColors.primary,
  );

  static const TextStyle restaurantName = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: AppColors.primary,
  );

  static const TextStyle orderNumber = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    color: AppColors.gray,
    decoration: TextDecoration.underline,
  );

  static const TextStyle priceOder = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: AppColors.primary,
  );

  static const TextStyle details = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    color: AppColors.grey,
  );
 

}
