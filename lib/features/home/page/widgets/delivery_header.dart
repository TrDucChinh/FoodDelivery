import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_color.dart';
import '../../../../core/routes/app_routers.dart';
import '../../../cart/page/bloc/cart_bloc.dart';
import '../../../cart/page/bloc/cart_state.dart';
import '../../../cart/page/bloc/cart_event.dart';
import '../../../location/bloc/location_bloc.dart';

class DeliveryHeader extends StatefulWidget {
  final VoidCallback? onMenuTap;
  final VoidCallback? onNotificationTap;

  const DeliveryHeader({
    super.key, 
    this.onMenuTap,
    this.onNotificationTap,
  });

  @override
  State<DeliveryHeader> createState() => _DeliveryHeaderState();
}

class _DeliveryHeaderState extends State<DeliveryHeader> {
  @override
  void initState() {
    super.initState();
    // Load cart items when widget is initialized
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CartBloc>().add(CartStarted());
      // Check location permission and get current address
      context.read<LocationBloc>().add(CheckLocationPermission());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Hamburger Menu
          InkWell(
            onTap: widget.onMenuTap ?? () {
              // context.push(RoutersPath.historyOrder);
              context.push(RoutersPath.menu);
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
                          color: AppColors.primary,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'Sen',
                        ),
                      ),
                      BlocBuilder<LocationBloc, LocationState>(
                        builder: (context, state) {
                          if (state is CurrentAddressLoaded) {
                            return Text(
                              state.address.length > 20 
                                  ? '${state.address.substring(0, 20)}...'
                                  : state.address,
                              style: TextStyle(
                                color: Color(0xFF676767),
                                fontSize: 14,
                                fontFamily: 'Sen',
                              ),
                            );
                          } else if (state is LocationLoading) {
                            return Text(
                              'Getting location...',
                              style: TextStyle(
                                color: Color(0xFF676767),
                                fontSize: 14,
                                fontFamily: 'Sen',
                              ),
                            );
                          } else if (state is LocationError) {
                            return Text(
                              'Location unavailable',
                              style: TextStyle(
                                color: Color(0xFF676767),
                                fontSize: 14,
                                fontFamily: 'Sen',
                              ),
                            );
                          }
                          return Text(
                            'Halal Lab office'.length > 20 
                                ? '${'Halal Lab office'.substring(0, 20)}...'
                                : 'Halal Lab office',
                            style: TextStyle(
                              color: Color(0xFF676767),
                              fontSize: 14,
                              fontFamily: 'Sen',
                            ),
                          );
                        },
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
          
          // CartIcon
          InkWell(
            onTap: () => context.push(RoutersPath.cart),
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
                BlocConsumer<CartBloc, CartState>(
                  listener: (context, state) {
                    // Force rebuild when cart state changes
                    setState(() {});
                  },
                  buildWhen: (previous, current) {
                    // Rebuild when state type changes
                    if (previous.runtimeType != current.runtimeType) {
                      return true;
                    }
                    // Rebuild when items change in CartLoaded state
                    if (previous is CartLoaded && current is CartLoaded) {
                      return previous.items.length != current.items.length;
                    }
                    return true;
                  },
                  builder: (context, state) {
                    if (state is CartLoaded) {
                      return Positioned(
                        top: 0,
                        right: 0,
                        child: Container(
                          width: 18,
                          height: 18,
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              state.items.length.toString(),
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}