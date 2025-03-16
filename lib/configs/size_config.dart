import 'package:flutter/material.dart';

class SizeConfig {
  static late MediaQueryData _mediaQueryData;
  static late double screenWidth;
  static late double screenHeight;
  static late double defaultSize;
  static late Orientation orientation;
  static late double blockSizeHorizontal;
  static late double blockSizeVertical;
  static late double _safeAreaHorizontal;
  static late double _safeAreaVertical;
  static late double safeBlockHorizontal;
  static late double safeBlockVertical;
  static late double textScaleFactor;
  static late bool isTablet;
  static late bool isMobile;

  void init(BuildContext context) {
    _mediaQueryData = MediaQuery.of(context);
    screenWidth = _mediaQueryData.size.width;
    screenHeight = _mediaQueryData.size.height;
    orientation = _mediaQueryData.orientation;
    textScaleFactor = _mediaQueryData.textScaleFactor;

    // Check device type
    isTablet = screenWidth > 600;
    isMobile = screenWidth <= 600;

    // Block sizes for responsive units
    blockSizeHorizontal = screenWidth / 100;
    blockSizeVertical = screenHeight / 100;

    // Safe area block sizes
    _safeAreaHorizontal = _mediaQueryData.padding.left + _mediaQueryData.padding.right;
    _safeAreaVertical = _mediaQueryData.padding.top + _mediaQueryData.padding.bottom;
    safeBlockHorizontal = (screenWidth - _safeAreaHorizontal) / 100;
    safeBlockVertical = (screenHeight - _safeAreaVertical) / 100;

    // Default size for consistent spacing
    defaultSize = orientation == Orientation.landscape
        ? screenHeight * 0.024
        : screenWidth * 0.024;
  }

  // Responsive font sizes
  static double getFontSize(double size) {
    return size * textScaleFactor;
  }

  // Responsive spacing
  static double getProportionateScreenHeight(double inputHeight) {
    return (inputHeight / 812.0) * screenHeight;
  }

  static double getProportionateScreenWidth(double inputWidth) {
    return (inputWidth / 375.0) * screenWidth;
  }

  // Responsive padding
  static EdgeInsets getResponsivePadding({
    double? all,
    double? horizontal,
    double? vertical,
    double? left,
    double? top,
    double? right,
    double? bottom,
  }) {
    return EdgeInsets.only(
      left: getProportionateScreenWidth(left ?? horizontal ?? all ?? 0),
      top: getProportionateScreenHeight(top ?? vertical ?? all ?? 0),
      right: getProportionateScreenWidth(right ?? horizontal ?? all ?? 0),
      bottom: getProportionateScreenHeight(bottom ?? vertical ?? all ?? 0),
    );
  }

  // Responsive radius
  static double getResponsiveRadius(double radius) {
    return getProportionateScreenWidth(radius);
  }

  // Get responsive width for containers
  static double getResponsiveContainerWidth() {
    if (isTablet) {
      return screenWidth * 0.7; // 70% of screen width for tablets
    }
    return screenWidth * 0.9; // 90% of screen width for mobile
  }

  // Get responsive height for containers
  static double getResponsiveContainerHeight(double percentage) {
    return screenHeight * (percentage / 100);
  }

  // Get responsive spacing
  static double getResponsiveSpacing(double spacing) {
    return defaultSize * spacing;
  }
} 