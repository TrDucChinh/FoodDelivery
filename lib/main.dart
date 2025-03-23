import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_delivery_app/core/config/size_config.dart';
import 'package:food_delivery_app/core/theme/app_theme.dart';
import 'package:food_delivery_app/common/helpers/app_status_bar.dart';
import 'package:food_delivery_app/firebase_options.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';

import 'core/routes/go_router.dart';
import 'features/auth/bloc/remeber_cubit.dart';
import 'features/home/bloc/greeting/greeting_bloc.dart';
import 'features/home/bloc/home/home_bloc.dart';
import 'features/home/bloc/home/home_event.dart';
import 'features/home/data/restaurant_repository.dart';
import 'features/result_search/bloc/food_bloc.dart';
import 'features/result_search/data/food_repository.dart';
import 'features/search/bloc/search_bloc.dart';
import 'features/search/data/search_repository.dart';
import 'features/restaurant_detail/bloc/restaurant_detail_bloc.dart';
import 'features/food_detail/bloc/food_detail_bloc.dart';
import 'features/food_detail/data/food_detail_repository.dart';
import 'features/cart/page/bloc/cart_bloc.dart';
import 'features/cart/page/bloc/cart_event.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: kIsWeb
        ? HydratedStorageDirectory.web
        : HydratedStorageDirectory((await getTemporaryDirectory()).path),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize SizeConfig
    SizeConfig().init(context);

    AppStatusBar.instance.setDarkStatusBar();
    return MultiBlocProvider(
      providers: [
        BlocProvider<CartBloc>(
          create: (context) => CartBloc()..add(CartStarted()),
        ),
      ],
      child: MultiRepositoryProvider(
        providers: [
          RepositoryProvider(create: (context) => RestaurantRepository()),
          RepositoryProvider(create: (context) => SearchRepository()),
          RepositoryProvider(create: (context) => FoodRepository()),
          RepositoryProvider(
            create: (context) => FoodDetailRepository(
              cartBloc: context.read<CartBloc>(),
            ),
          ),
        ],
        child: MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (_) => RemeberCubit(),
            ),
            BlocProvider(
              create: (context) => HomeBloc(
                repository: context.read<RestaurantRepository>(),
              )..add(LoadHomeData()),
            ),
            BlocProvider(
              create: (_) => GreetingBloc(),
            ),
            BlocProvider(
              create: (context) => SearchBloc(
                searchRepository: context.read<SearchRepository>(),
              ),
            ),
            BlocProvider(
              create: (_) => FoodBloc(
                repository: context.read<FoodRepository>(),
              ),
            ),
            BlocProvider(create: (context) => RestaurantDetailBloc()),
            BlocProvider(
              create: (context) => FoodDetailBloc(
                repository: context.read<FoodDetailRepository>(),
              ),
            ),
          ],
          child: Builder(
            builder: (context) {
              SizeConfig().init(context);

              return BlocBuilder<RemeberCubit, bool>(
                builder: (context, state) => MaterialApp.router(
                  debugShowCheckedModeBanner: false,
                  theme: AppTheme.lightTheme,
                  routerConfig: router,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
