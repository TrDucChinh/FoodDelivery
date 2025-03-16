import 'package:flutter/material.dart';

class FoodStyles {
  static const Color primaryTextColor = Color(0xFF32343E);
  static const Color darkTextColor = Color(0xFF181C2E);
  static const Color restaurantBackgroundColor = Color(0xFF98A8B8);

  static const double borderRadius = 20.0;
  static const double horizontalPadding = 24.0;
  static const double verticalPadding = 50.0;
  static const double maxWidth = 480.0;
  static const double imageGap = 20.0;

  static const TextStyle titleStyle = TextStyle(
    color: primaryTextColor,
    fontSize: 20.0,
    fontFamily: 'Sen',
    fontWeight: FontWeight.w400,
  );

  static const TextStyle ratingStyle = TextStyle(
    color: darkTextColor,
    fontSize: 16.0,
    fontFamily: 'Sen',
    fontWeight: FontWeight.w700,
  );

  static const TextStyle infoStyle = TextStyle(
    color: darkTextColor,
    fontSize: 14.0,
    fontFamily: 'Sen',
    fontWeight: FontWeight.w400,
  );
}