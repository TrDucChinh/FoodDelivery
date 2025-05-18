import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../common/helpers/app_status_bar.dart';
import '../../../common/utils/validate.dart';
import '../../../common/widgets/checkbox.dart';
import '../../../common/widgets/custom_span_text.dart';
import '../../../common/widgets/custom_textformfield.dart';
import '../../../core/routes/app_routers.dart';
import '../../../core/theme/app_color.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _passwordFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _checkCurrentUser();
  }

  void _checkCurrentUser() {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      // User is already logged in, navigate to home
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.go(RoutersPath.home);
      });
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  void _clearForm() {
    _formKey.currentState?.reset();
    _emailController.clear();
    _passwordController.clear();
    _emailFocusNode.unfocus();
    _passwordFocusNode.unfocus();
  }

  void _validateAndLogin(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      FirebaseAuth.instance
          .signInWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      )
          .then((userCredential) {
        // Handle successful login
        context.go(RoutersPath.home);
      }).catchError((error) {
        // Handle login error
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Login failed: $error')),
        );
      });
      _clearForm();
    }
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      AppStatusBar.instance.setDarkStatusBar();
    });

    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        backgroundColor: AppColors.darkBackground,
        toolbarHeight: 45,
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
                  'Log In',
                  style: GoogleFonts.sen().copyWith(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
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
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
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
                    key: _formKey, // Gắn key cho form
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 24),

                        CustomSpanText(firstText: 'EMAIL ', secondText: '*'),

                        SizedBox(height: 8),

                        /// Email Field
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

                        SizedBox(height: 24),
                        CustomSpanText(firstText: 'PASSWORD ', secondText: '*'),
                        SizedBox(height: 8),

                        /// Password Field
                        CustomTextFormField(
                          focusNode: _passwordFocusNode,
                          hintText: 'Password',
                          controller: _passwordController,
                          isPassword: true,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Password is required';
                            } else if (!Validate.isPassword(value)) {
                              return 'Password must be at least 8 characters, include letters and numbers';
                            }
                            return null;
                          },
                        ),

                        SizedBox(height: 24),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CustomCheckBox(),
                            InkWell(
                              onTap: () {
                                _clearForm();

                                context.push(RoutersPath.forgotPassword);
                              },
                              child: Text(
                                'Forgot Password',
                                style: GoogleFonts.sen().copyWith(
                                  color: AppColors.primary,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 29),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            minimumSize: Size(double.infinity, 62),
                          ),
                          onPressed: () {
                            _validateAndLogin(context);
                            // context.go(RoutersPath.home);
                          },
                          child: Text(
                            'LOG IN',
                            style: GoogleFonts.sen().copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        SizedBox(height: 38),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Dont have an account?',
                              style: GoogleFonts.sen().copyWith(
                                color: AppColors.grey,
                                fontSize: 16,
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                _clearForm();

                                context.push(RoutersPath.register);
                              },
                              child: Text(
                                'SIGN UP',
                                style: GoogleFonts.sen().copyWith(
                                  color: AppColors.primary,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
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
