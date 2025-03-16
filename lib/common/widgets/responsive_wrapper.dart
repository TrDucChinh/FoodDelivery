import 'package:flutter/material.dart';
import '../utils/responsive_utils.dart';

class ResponsiveWrapper extends StatelessWidget {
  final Widget child;
  final bool centerContent;
  final EdgeInsets? padding;
  final Color? backgroundColor;

  const ResponsiveWrapper({
    super.key,
    required this.child,
    this.centerContent = true,
    this.padding,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backgroundColor,
      child: Center(
        child: Container(
          width: ResponsiveUtils.getContainerWidth(context),
          padding: padding ?? ResponsiveUtils.getScreenPadding(context),
          child: child,
        ),
      ),
    );
  }
} 