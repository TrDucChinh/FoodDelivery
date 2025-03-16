import 'package:flutter/material.dart';
import 'package:food_delivery_app/configs/routes/app_routers.dart';
import 'package:food_delivery_app/screens/auth/page/confirm_send_mail.dart';
import 'package:food_delivery_app/screens/auth/page/forgot_password.dart';
import 'package:food_delivery_app/screens/auth/page/login.dart';
import 'package:food_delivery_app/screens/auth/page/register.dart';
import 'package:food_delivery_app/screens/home/page/home_srceen.dart';
import 'package:food_delivery_app/screens/search/page/search_screen.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: RoutersPath.login,
    routes: [
      // LoginPage
      GoRoute(
        path: RoutersPath.login,
        pageBuilder: (context, state) => MaterialPage(
          child: LoginPage(),
        ),
      ),
      GoRoute(
        path: RoutersPath.forgotPassword,
        pageBuilder: (context, state) => MaterialPage(
          child: ForgotPasswordPage(),
        ),
      ),
      GoRoute(
        path: RoutersPath.confirmSendMail,
        pageBuilder: (context, state) => const MaterialPage(
          child: ConfirmSendMailPage(),
        ),
      ),
      GoRoute(
        path: RoutersPath.register,
        pageBuilder: (context, state) => MaterialPage(
          child: RegisterPage(),
        ),
      ),

      GoRoute(
        path: RoutersPath.home,
        pageBuilder: (context, state) => MaterialPage(
          child: HomeScreen(),
        ),
      ),

      GoRoute(
        path: RoutersPath.search,
        pageBuilder: (context, state) => MaterialPage(
          child: SearchScreen(),
        ),
      ),
    ],
  );
}
