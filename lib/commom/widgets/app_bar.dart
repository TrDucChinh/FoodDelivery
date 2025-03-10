import 'package:flutter/material.dart';
import 'package:food_delivery_app/core/configs/theme/app_color.dart';
import 'package:go_router/go_router.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key, required this.backgroundColor});
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor ?? AppColors.darkBackground,
      elevation: 0,
      leading: Transform.translate(
        offset: const Offset(
          14,
          0,
          
        ),
        child: IconButton(
          onPressed: () {
             context.pop();
          },
          icon: Container(
            height: 45,
            width: 45,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white, 
            ),
            child: const Icon(
              Icons.arrow_back_ios_new,
              color: Colors.black,
              size: 15,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(45);
}
