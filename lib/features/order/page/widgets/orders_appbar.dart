import 'package:flutter/material.dart';
import 'package:food_delivery_app/core/routes/app_routers.dart';
import 'package:food_delivery_app/core/theme/text_styles.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_color.dart';

class OrdersAppBar extends StatelessWidget {
  const OrdersAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.headerSpacing),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildBackButton(context),
          const Text(
            'My Orders',
            style: AppTextStyles.title,
          ),
          _buildMenuButton(),
        ],
      ),
    );
  }

  Widget _buildBackButton(BuildContext context) {
    return Container(
      width: 45,
      height: 45,
      decoration: const BoxDecoration(
        color: AppColors.lightGrey,
        shape: BoxShape.circle,
      ),
      child: IconButton(
        icon: const Icon(
          Icons.arrow_back_ios,
          color: AppColors.grey,
          size: 20,
        ),
        onPressed: () {
          context.push(RoutersPath.home);
        },
      ),
    );
  }

  Widget _buildMenuButton() {
    return Container(
      width: 45,
      height: 45,
      decoration: const BoxDecoration(
        color: AppColors.lightGrey,
        shape: BoxShape.circle,
      ),
      child: IconButton(
        icon: const Icon(
          Icons.more_horiz,
          color: AppColors.grey,
          size: 20,
        ),
        onPressed: () {},
      ),
    );
  }
}