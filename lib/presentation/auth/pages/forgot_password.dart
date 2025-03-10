import 'package:flutter/material.dart';
import 'package:food_delivery_app/commom/ultis/validate.dart';
import 'package:food_delivery_app/commom/widgets/app_bar.dart';
import 'package:food_delivery_app/commom/widgets/custom_span_text.dart';
import 'package:food_delivery_app/commom/widgets/custom_textformfield.dart';
import 'package:food_delivery_app/core/configs/routes/app_routers.dart';
import 'package:food_delivery_app/core/configs/theme/app_color.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final TextEditingController _emailController = TextEditingController();
  final FocusNode _emailFocusNode = FocusNode();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  void dispose() {
    _emailController.dispose();
    _emailFocusNode.dispose();
    super.dispose();
  }

  void _validateEmailToSend(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      context.push(
        RoutersPath.confirmSendMail,
        extra: _emailController.text.trim(),
      );
      _emailFocusNode.unfocus();
      _emailController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: CustomAppBar(
        backgroundColor: AppColors.darkBackground,
      ),
      body: Column(
        children: [
          Expanded(
            flex: 1,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Forgot Password',
                  style: GoogleFonts.sen().copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                  ),
                ),
                Text(
                  'Please sign in to your existing account',
                  style: GoogleFonts.sen().copyWith(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                child: Padding(
                  padding: EdgeInsets.only(
                    left: 24,
                    right: 24,
                    bottom: MediaQuery.of(context).viewInsets.bottom + 20,
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 24),
                        CustomSpanText(firstText: 'EMAIL ', secondText: '*'),
                        const SizedBox(height: 8),
                        // ForgotEmailTextField

                        CustomTextFormField(
                          focusNode: _emailFocusNode,
                          hintText: 'YourEmail@gmail.com',
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Email is required';
                            } else if (!Validate.isEmail(value)) {
                              return 'Invalid email';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 30),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size(double.infinity, 62),
                          ),
                          onPressed: () {
                            _validateEmailToSend(context);
                          },
                          child: Text(
                            'SEND TO EMAIL',
                            style: GoogleFonts.sen().copyWith(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
