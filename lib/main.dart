import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_delivery_app/commom/helpers/app_status_bar.dart';
import 'package:food_delivery_app/configs/routes/go_router.dart';
import 'package:food_delivery_app/configs/size_config.dart';
import 'package:food_delivery_app/configs/theme/app_theme.dart';
import 'package:food_delivery_app/firebase_options.dart';
import 'package:food_delivery_app/repositories/restaurant_repository.dart';
import 'package:food_delivery_app/repositories/search_repository.dart';
import 'package:food_delivery_app/screens/auth/bloc/remeber_cubit.dart';
import 'package:food_delivery_app/screens/home/bloc/greeting/greeting_bloc.dart';
import 'package:food_delivery_app/screens/home/bloc/home/home_bloc.dart';
import 'package:food_delivery_app/screens/home/bloc/home/home_event.dart';
import 'package:food_delivery_app/screens/search/bloc/search_bloc.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';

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
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (context) => RestaurantRepository()),
        RepositoryProvider(create: (context) => SearchRepository()),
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
        ],
        child: Builder(
          builder: (context) {
            SizeConfig().init(context);

            return BlocBuilder<RemeberCubit, bool>(
              builder: (context, state) => MaterialApp.router(
                debugShowCheckedModeBanner: false,
                theme: AppTheme.lightTheme,
                routerConfig: AppRouter.router,
              ),
            );
          },
        ),
      ),
    );
  }
}
