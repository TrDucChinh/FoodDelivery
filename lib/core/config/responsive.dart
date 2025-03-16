import 'package:flutter/material.dart';
import 'size_config.dart';

extension ResponsiveSize on num {
  double get h => SizeConfig.getProportionateScreenHeight(toDouble());
  double get w => SizeConfig.getProportionateScreenWidth(toDouble());
  double get sp => SizeConfig.getFontSize(toDouble());
  double get r => SizeConfig.getResponsiveRadius(toDouble());
}

extension ResponsiveWidget on Widget {
  Widget responsive({
    double? width,
    double? height,
    EdgeInsets? margin,
    EdgeInsets? padding,
  }) {
    return Container(
      width: width?.w,
      height: height?.h,
      margin: margin ?? EdgeInsets.zero,
      padding: padding ?? EdgeInsets.zero,
      child: this,
    );
  }

  Widget paddingAll(double padding) {
    return Container(
      padding: EdgeInsets.all(padding.w),
      child: this,
    );
  }

  Widget paddingSymmetric({double horizontal = 0, double vertical = 0}) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: horizontal.w,
        vertical: vertical.h,
      ),
      child: this,
    );
  }

  Widget paddingOnly({
    double left = 0,
    double top = 0,
    double right = 0,
    double bottom = 0,
  }) {
    return Container(
      padding: EdgeInsets.only(
        left: left.w,
        top: top.h,
        right: right.w,
        bottom: bottom.h,
      ),
      child: this,
    );
  }

  Widget marginAll(double margin) {
    return Container(
      margin: EdgeInsets.all(margin.w),
      child: this,
    );
  }

  Widget marginSymmetric({double horizontal = 0, double vertical = 0}) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: horizontal.w,
        vertical: vertical.h,
      ),
      child: this,
    );
  }

  Widget marginOnly({
    double left = 0,
    double top = 0,
    double right = 0,
    double bottom = 0,
  }) {
    return Container(
      margin: EdgeInsets.only(
        left: left.w,
        top: top.h,
        right: right.w,
        bottom: bottom.h,
      ),
      child: this,
    );
  }
} 