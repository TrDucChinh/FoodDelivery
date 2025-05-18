import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final VoidCallback? onTap;

  const CategoryCard({
    super.key,
    required this.imageUrl,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth > 600;
    final isLargeTablet = screenWidth > 900;

    final cardSize = isLargeTablet ? 160.0 : (isTablet ? 140.0 : 120.0);
    final imageSize = cardSize * 0.75;
    final imageHeight = imageSize * 0.8;
    final spacing = isTablet ? 12.0 : 10.0;

    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: cardSize,
            height: cardSize,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(isTablet ? 28 : 24),
              boxShadow: [
                BoxShadow(
                  color: Color(0xFFD8DAE0).withOpacity(0.68),
                  offset: Offset(1, isTablet ? 14 : 12),
                  blurRadius: isTablet ? 24 : 20,
                ),
              ],
            ),
            child: Center(
              child: Image.network(
                imageUrl,
                width: imageSize,
                height: imageHeight,
                fit: BoxFit.contain,
              ),
            ),
          ),
          SizedBox(height: spacing),
          Text(
            title,
            style: TextStyle(
              color: Color(0xFF32343E),
              fontSize: isLargeTablet ? 20 : (isTablet ? 18 : 16),
              fontFamily: 'Sen',
              fontWeight: FontWeight.w700,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
