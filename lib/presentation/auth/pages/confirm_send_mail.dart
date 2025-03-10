import 'package:flutter/material.dart';
import 'package:food_delivery_app/commom/widgets/app_bar.dart';
import 'package:food_delivery_app/core/configs/routes/app_routers.dart';
import 'package:food_delivery_app/core/configs/theme/app_color.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class ConfirmSendMailPage extends StatelessWidget {
  const ConfirmSendMailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final email = GoRouterState.of(context).extra as String? ?? 'No Email';
    print('Email: $email');
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: CustomAppBar(
        backgroundColor: AppColors.darkBackground,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Confirm Send Mail',
              style: GoogleFonts.sen().copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 30,
              ),
            ),
            Container(
              margin: EdgeInsets.symmetric(
                horizontal: 45,
              ),
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'We have sent an email to ',
                      style: GoogleFonts.sen().copyWith(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                    TextSpan(
                      text: email,
                      style: GoogleFonts.sen().copyWith(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextSpan(
                      text: ' with instructions to reset your password',
                      style: GoogleFonts.sen().copyWith(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(
              height: 65,
            ),
            Container(
              margin: EdgeInsets.symmetric(
                horizontal: 24,
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 62),
                ),
                onPressed: () {
                  context.go(RoutersPath.login);
                },
                child: Text(
                  'BACK TO LOG IN',
                  style: GoogleFonts.sen().copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
