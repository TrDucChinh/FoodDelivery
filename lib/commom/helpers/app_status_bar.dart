import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery_app/core/configs/theme/app_color.dart';

class AppStatusBar {
  AppStatusBar._();

  static final AppStatusBar instance = AppStatusBar._();

  /// Cài đặt Status Bar cho nền tối
  void setDarkStatusBar() {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: AppColors.darkBackground,
        statusBarIconBrightness: Brightness.light, 
      ),
    );
  }

  /// Cài đặt Status Bar cho nền sáng
  void setLightStatusBar() {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark,
      ),
    );
  }
}
