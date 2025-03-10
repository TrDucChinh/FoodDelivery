import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_delivery_app/commom/helpers/app_status_bar.dart';
import 'package:food_delivery_app/core/configs/routes/go_router.dart';
import 'package:food_delivery_app/core/configs/theme/app_theme.dart';
import 'package:food_delivery_app/firebase_options.dart';
import 'package:food_delivery_app/presentation/auth/bloc/remeber_cubit.dart';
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
    AppStatusBar.instance.setDarkStatusBar();
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => RemeberCubit(),
        ),
      ],
      child: BlocBuilder<RemeberCubit, bool>(
        builder: (context, state) => MaterialApp.router(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          routerConfig: AppRouter.router,
        ),
      ),
    );
  }
}
