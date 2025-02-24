import 'package:flutter/material.dart';
import 'package:food_delivery_app/core/configs/routes/app_routers.dart';
import 'package:food_delivery_app/presentation/auth/pages/confirm_send_mail.dart';
import 'package:food_delivery_app/presentation/auth/pages/forgot_password.dart';
import 'package:food_delivery_app/presentation/auth/pages/login.dart';
import 'package:food_delivery_app/presentation/auth/pages/register.dart';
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
    ],
  );
}
