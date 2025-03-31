import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_delivery_app/features/cart/page/widgets/congratulations.dart';
import 'package:food_delivery_app/features/order/page/orders_screen.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/page/confirm_send_mail.dart';
import '../../features/auth/page/forgot_password.dart';
import '../../features/auth/page/login.dart';
import '../../features/auth/page/register.dart';
import '../../features/home/page/home_srceen.dart';
import '../../features/result_search/bloc/food_bloc.dart';
import '../../features/result_search/bloc/food_event.dart';
import '../../features/result_search/data/food_repository.dart';
import '../../features/result_search/page/food_item.dart';
import '../../features/search/page/search_screen.dart';
import '../../features/restaurant_detail/page/restaurant_details_screen.dart';
import '../../features/food_detail/page/food_detail_screen.dart';
import '../../features/food_detail/bloc/food_detail_bloc.dart';
import '../../features/food_detail/bloc/food_detail_event.dart';
import '../../features/food_detail/data/food_detail_repository.dart';
import '../../features/cart/page/cart_screen.dart';
import 'app_routers.dart';

final router = GoRouter(
  initialLocation: RoutersPath.login,
  routes: [
    GoRoute(
      path: RoutersPath.login,
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: RoutersPath.register,
      builder: (context, state) => const RegisterPage(),
    ),
    GoRoute(
      path: RoutersPath.forgotPassword,
      builder: (context, state) => const ForgotPasswordPage(),
    ),
    GoRoute(
      path: RoutersPath.confirmSendMail,
      builder: (context, state) => const ConfirmSendMailPage(),
    ),
    GoRoute(
      path: RoutersPath.home,
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: RoutersPath.search,
      builder: (context, state) => const SearchScreen(),
    ),
    GoRoute(
      path: '/food-search/:query',
      name: 'foodSearch',
      builder: (context, state) {
        final query = state.pathParameters['query'] ?? '';
        return BlocProvider(
          create: (context) => FoodBloc(
            repository: context.read<FoodRepository>(),
          )..add(SearchFood(query)),
          child: FoodItem(query: query),
        );
      },
    ),
    GoRoute(
      path: RoutersPath.restaurantDetail,
      name: 'restaurantDetail',
      builder: (context, state) => const RestaurantViewScreen(),
    ),
    GoRoute(
      path: RoutersPath.foodDetail,
      name: 'foodDetail',
      builder: (context, state) {
        final foodId = state.pathParameters['id'] ?? '';
        return BlocProvider(
          create: (context) => FoodDetailBloc(
            repository: context.read<FoodDetailRepository>(),
          )..add(LoadFoodDetail(foodId)),
          child: FoodDetailScreen(foodId: foodId),
        );
      },
    ),
    GoRoute(
      path: RoutersPath.cart,
      builder: (context, state) => const CartScreen(),
    ),
    GoRoute(
      path: RoutersPath.finishOrder,
      builder: (context, state) => const PaymentSuccessfulScreen(),
    ),
    GoRoute(
      path: RoutersPath.historyOrder,
      builder: (context, state) => const OrdersScreen(),
    ),
  ],
);
