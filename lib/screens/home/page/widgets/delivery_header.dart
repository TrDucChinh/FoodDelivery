import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:food_delivery_app/configs/theme/app_color.dart';

class DeliveryHeader extends StatelessWidget {
  final VoidCallback? onMenuTap;
  final VoidCallback? onNotificationTap;

  const DeliveryHeader({
    super.key, 
    this.onMenuTap,
    this.onNotificationTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Hamburger Menu
        InkWell(
          onTap: onMenuTap ?? () {
            // Default action if no callback provided
            // Scaffold.of(context).openDrawer();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Hamburger'),
                duration: Duration(seconds: 1),
              ),
            );
          },
          borderRadius: BorderRadius.circular(20),
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.lightGrey,
              shape: BoxShape.circle,
            ),
            child: Center(
              child:SvgPicture.asset(
                'assets/icons/HamburgerIcon.svg',
                colorFilter: ColorFilter.mode(
                  AppColors.darkGrey, 
                  BlendMode.srcIn,
                ),
                width: 24,
                height: 24,
              ),
            ),
          ),
        ),
        SizedBox(
          width: 8,
        ),
        // Delivery Location
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(left: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'DELIVER TO',
                      style: TextStyle(
                        color: Color(0xFFFC6E2A),
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'Sen',
                      ),
                    ),
                    Text(
                      'Halal Lab office',
                      style: TextStyle(
                        color: Color(0xFF676767),
                        fontSize: 14,
                        fontFamily: 'Sen',
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 9),
                Icon(
                  Icons.keyboard_arrow_down,
                  color: Color(0xFF676767),
                  size: 16,
                ),
              ],
            ),
          ),
        ),
        
        // Notification Icon
        InkWell(
          onTap: onNotificationTap ?? () {
            // Default action if no callback provided
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Notifications'),
                duration: Duration(seconds: 1),
              ),
            );
          },
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Color(0xFF181C2E),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: SvgPicture.asset(
                    'assets/icons/Cart.svg',
                    colorFilter: ColorFilter.mode(
                      Colors.white, 
                      BlendMode.srcIn,
                    ),
                    width: 20,
                    height: 20,
                  ),
                ),
              ),
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                    color: Color(0xFFFF7622),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '2',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}