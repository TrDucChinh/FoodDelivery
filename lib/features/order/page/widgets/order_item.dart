import 'package:flutter/material.dart';
import '../../../../core/theme/app_color.dart';
import '../../../../core/theme/text_styles.dart';

class OrderItem extends StatelessWidget {
  final String restaurantName;
  final String orderNumber;
  final double price;
  final String date;
  final String itemCount;

  const OrderItem({
    super.key,
    required this.restaurantName,
    required this.orderNumber,
    required this.price,
    required this.date,
    required this.itemCount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: AppSpacing.itemPadding),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: AppColors.divider,
            width: 1,
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: AppColors.imagePlaceholder,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          const SizedBox(width: AppSpacing.itemGap),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      restaurantName,
                      style: AppTextStyles.restaurantName,
                    ),
                    Text(
                      '#$orderNumber',
                      style: AppTextStyles.orderNumber,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Text(
                      '\$$price',
                      style: AppTextStyles.price,
                    ),
                    const SizedBox(width: 14),
                    Container(
                      width: 1,
                      height: 16,
                      color: AppColors.lightGrey,
                    ),
                    const SizedBox(width: 14),
                    Row(
                      children: [
                        Text(
                          date,
                          style: AppTextStyles.details,
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 4,
                          height: 4,
                          decoration: const BoxDecoration(
                            color: AppColors.grey,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '$itemCount Items',
                          style: AppTextStyles.details,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}