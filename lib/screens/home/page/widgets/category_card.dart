import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget {
  final String imageUrl;
  final String title;

  const CategoryCard({
    super.key,
    required this.imageUrl,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 122,
          height: 122,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Color(0xFFD8DAE0).withOpacity(0.68),
                offset: Offset(1, 12),
                blurRadius: 20,
              ),
            ],
          ),
          child: Center(
            child: Image.network(
              imageUrl,
              width: 96,
              height: 81,
              fit: BoxFit.contain,
            ),
          ),
        ),
        SizedBox(height: 14),
        Text(
          title,
          style: TextStyle(
            color: Color(0xFF32343E),
            fontSize: 18,
            fontFamily: 'Sen',
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}