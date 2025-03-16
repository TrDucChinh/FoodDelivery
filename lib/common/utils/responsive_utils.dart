import 'package:flutter/material.dart';

class ResponsiveUtils {
  static bool isMobile(BuildContext context) => MediaQuery.of(context).size.width < 600;
  static bool isTablet(BuildContext context) => MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width < 1200;
  static bool isDesktop(BuildContext context) => MediaQuery.of(context).size.width >= 1200;

  static double getScreenWidth(BuildContext context) => MediaQuery.of(context).size.width;
  static double getScreenHeight(BuildContext context) => MediaQuery.of(context).size.height;

  // Responsive padding
  static EdgeInsets getScreenPadding(BuildContext context) {
    final double screenWidth = getScreenWidth(context);
    if (isMobile(context)) {
      return EdgeInsets.all(screenWidth * 0.04); // 4% of screen width
    } else if (isTablet(context)) {
      return EdgeInsets.all(screenWidth * 0.06); // 6% of screen width
    } else {
      return EdgeInsets.all(screenWidth * 0.08); // 8% of screen width
    }
  }

  // Responsive font sizes
  static double getResponsiveFontSize(BuildContext context, {required double baseFontSize}) {
    if (isMobile(context)) {
      return baseFontSize;
    } else if (isTablet(context)) {
      return baseFontSize * 1.2;
    } else {
      return baseFontSize * 1.4;
    }
  }

  // Responsive container width
  static double getContainerWidth(BuildContext context) {
    if (isMobile(context)) {
      return getScreenWidth(context) * 0.9; // 90% of screen width
    } else if (isTablet(context)) {
      return 600; // Fixed width for tablets
    } else {
      return 1100; // Fixed width for desktop
    }
  }

  // Responsive grid columns
  static int getGridColumns(BuildContext context) {
    if (isMobile(context)) {
      return 2; // 2 columns for mobile
    } else if (isTablet(context)) {
      return 3; // 3 columns for tablet
    } else {
      return 4; // 4 columns for desktop
    }
  }

  // Responsive spacing
  static double getSpacing(BuildContext context, {required double baseSpacing}) {
    if (isMobile(context)) {
      return baseSpacing;
    } else if (isTablet(context)) {
      return baseSpacing * 1.5;
    } else {
      return baseSpacing * 2;
    }
  }
} 