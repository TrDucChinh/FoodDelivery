import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/theme/app_color.dart';

class CustomSpanText extends StatelessWidget {
  final String firstText;
  final String secondText;
  const CustomSpanText({
    super.key,
    required this.firstText,
    required this.secondText,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: firstText,
            style: GoogleFonts.sen()
                .copyWith(fontSize: 14, color: AppColors.textColor),
          ),
          TextSpan(
          
            text: secondText,
            style: GoogleFonts.sen()
                .copyWith(fontSize: 14, color: AppColors.red ),
          ),
        ],
      ),
    );
  }
}
