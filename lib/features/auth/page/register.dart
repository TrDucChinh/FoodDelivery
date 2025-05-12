import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery_app/models/user.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../common/utils/validate.dart';
import '../../../common/widgets/app_bar.dart';
import '../../../common/widgets/custom_span_text.dart';
import '../../../common/widgets/custom_textformfield.dart';
import '../../../core/theme/app_color.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final FocusNode _name = FocusNode();
  final FocusNode _email = FocusNode();
  final FocusNode _pas = FocusNode();
  final FocusNode _conPas = FocusNode();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _name.dispose();
    _email.dispose();
    _pas.dispose();
    _conPas.dispose();
    super.dispose();
  }

  void _validateAndSubmit(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      createUserWithEmailAndPassword();
      _formClear();
    }
  }

  void _formClear() {
    _nameController.clear();
    _emailController.clear();
    _passwordController.clear();
    _confirmPasswordController.clear();
    _name.unfocus();
    _email.unfocus();
    _pas.unfocus();
    _conPas.unfocus();
  }

  Future<void> createUserWithEmailAndPassword() async {
    try {
      final String name = _nameController.text.trim();
      final String email = _emailController.text.trim();
      final String password = _passwordController.text.trim();
      
      final UserCredential userCredential =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final User? user = userCredential.user;
      if (user != null) {
        final FirebaseFirestore firestore = FirebaseFirestore.instance;
        final userDocRef = firestore.collection('users').doc(user.uid);

        final userData = UserModel(
          id: user.uid,
          name: name,
          email: email,
          bio: '',
          phone: '',
        );

        // Set user data in Firestore
        await userDocRef.set(userData.toJson());
        print('User data saved to Firestore: $userData');

        // Show success message
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Registration successful!')),
          );
        }
      }
    } on FirebaseAuthException catch (e) {
      print('Firebase Auth Error: ${e.message}');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Registration failed: ${e.message}')),
        );
      }
    } catch (e) {
      print('Error saving user data: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('An error occurred during registration'),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: AppColors.darkBackground,
      appBar: const CustomAppBar(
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
                  'SIGN UP',
                  style: GoogleFonts.sen().copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'Please sign up to get started',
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
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: 24,
                        ),
                        CustomSpanText(firstText: 'NAME ', secondText: '*'),
                        SizedBox(
                          height: 8,
                        ),

                        // Name Field
                        CustomTextFormField(
                          hintText: 'Your Name',
                          controller: _nameController,
                          focusNode: _name,
                          keyboardType: TextInputType.name,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Name cannot be empty';
                            } else if (!Validate.isName(value)) {
                              return 'Invalid name';
                            }
                            return null;
                          },
                        ),

                        SizedBox(
                          height: 24,
                        ),
                        CustomSpanText(firstText: 'EMAIL ', secondText: '*'),
                        SizedBox(
                          height: 8,
                        ),

                        // Email Field
                        CustomTextFormField(
                          hintText: 'Your Email',
                          controller: _emailController,
                          focusNode: _email,
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Email cannot be empty';
                            } else if (!Validate.isEmail(value)) {
                              return 'Invalid email';
                            }
                            return null;
                          },
                        ),

                        SizedBox(
                          height: 24,
                        ),
                        CustomSpanText(firstText: 'PASSWORD ', secondText: '*'),
                        SizedBox(
                          height: 8,
                        ),
                        // Password Field
                        CustomTextFormField(
                          hintText: 'Password',
                          controller: _passwordController,
                          focusNode: _pas,
                          keyboardType: TextInputType.visiblePassword,
                          isPassword: true,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Password cannot be empty';
                            } else if (!Validate.isPassword(value)) {
                              return 'Password must be at least 8 characters, include letters and numbers';
                            }
                            return null;
                          },
                        ),
                        SizedBox(
                          height: 24,
                        ),
                        CustomSpanText(
                            firstText: 'CONFIRM PASSWORD ', secondText: '*'),
                        SizedBox(
                          height: 8,
                        ),
                        // Confirm Password Field
                        CustomTextFormField(
                          hintText: 'Confirm Password',
                          controller: _confirmPasswordController,
                          focusNode: _conPas,
                          keyboardType: TextInputType.visiblePassword,
                          isPassword: true,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Password cannot be empty';
                            } else if (value != _passwordController.text) {
                              return 'Password not match';
                            }
                            return null;
                          },
                        ),
                        SizedBox(
                          height: 47,
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size(double.infinity, 62),
                          ),
                          onPressed: () async {
                            _validateAndSubmit(context);
                          },
                          child: Text(
                            'SIGN UP',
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
