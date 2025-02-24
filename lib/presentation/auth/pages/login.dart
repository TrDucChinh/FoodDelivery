// import 'package:flutter/material.dart';
// import 'package:food_delivery_app/commom/helpers/app_status_bar.dart';
// import 'package:food_delivery_app/commom/widgets/checkbox.dart';
// import 'package:food_delivery_app/commom/widgets/password_field.dart';
// import 'package:food_delivery_app/core/configs/routes/app_routers.dart';
// import 'package:food_delivery_app/core/configs/theme/app_color.dart';
// import 'package:go_router/go_router.dart';
// import 'package:google_fonts/google_fonts.dart';

// class LoginPage extends StatefulWidget {
//   const LoginPage({super.key});

//   @override
//   State<LoginPage> createState() => _LoginPageState();
// }

// class _LoginPageState extends State<LoginPage> {
//   final _formKey = GlobalKey<FormState>(); // 🔹 Key để quản lý form
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   final FocusNode _emailFocusNode = FocusNode();
//   final FocusNode _passwordFocusNode = FocusNode();

//   @override
//   void dispose() {
//     _emailController.dispose();
//     _passwordController.dispose();
//     _emailFocusNode.dispose();
//     _passwordFocusNode.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       AppStatusBar.instance.setDarkStatusBar();
//     });

//     return Scaffold(
//       backgroundColor: AppColors.darkBackground,
//       appBar: AppBar(
//         backgroundColor: AppColors.darkBackground,
//         toolbarHeight: 45,
//       ),
//       body: Form(
//         // 🔹 Bọc tất cả trong Form
//         key: _formKey,
//         child: Column(
//           children: [
//             Expanded(
//               flex: 1,
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   Text(
//                     'Log In',
//                     style: GoogleFonts.sen().copyWith(
//                       color: Colors.white,
//                       fontSize: 30,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   Text(
//                     'Please sign in to your existing account',
//                     style: GoogleFonts.sen().copyWith(
//                       color: Colors.white,
//                       fontSize: 16,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Expanded(
//               flex: 2,
//               child: Container(
//                 decoration: const BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.only(
//                     topLeft: Radius.circular(24),
//                     topRight: Radius.circular(24),
//                   ),
//                 ),
//                 child: SingleChildScrollView(
//                   keyboardDismissBehavior:
//                       ScrollViewKeyboardDismissBehavior.onDrag,
//                   child: Padding(
//                     padding: EdgeInsets.only(
//                       left: 24,
//                       right: 24,
//                       bottom: MediaQuery.of(context).viewInsets.bottom + 20,
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         SizedBox(height: 24),
//                         Text(
//                           'EMAIL',
//                           style: GoogleFonts.sen().copyWith(fontSize: 13),
//                         ),
//                         SizedBox(height: 8),
//                         TextFormField(
//                           controller: _emailController,
//                           focusNode: _emailFocusNode,
//                           maxLines: 1,
//                           keyboardType: TextInputType.emailAddress,
//                           decoration: InputDecoration(
//                             fillColor: AppColors.lightGrey,
//                             filled: true,
//                             hintText: 'YourEmail@gmail.com',
//                             hintStyle: GoogleFonts.sen().copyWith(
//                               color: Colors.grey,
//                             ),
//                             enabledBorder: OutlineInputBorder(
//                               borderSide: BorderSide.none,
//                               borderRadius: BorderRadius.circular(10),
//                             ),
//                             focusedBorder: OutlineInputBorder(
//                               borderSide: BorderSide.none,
//                               borderRadius: BorderRadius.circular(10),
//                             ),
//                             errorBorder: OutlineInputBorder(
//                               // 🔹 Thêm border đỏ khi lỗi
//                               borderSide: BorderSide(color: Colors.red),
//                               borderRadius: BorderRadius.circular(10),
//                             ),
//                             focusedErrorBorder: OutlineInputBorder(
//                               // 🔹 Khi focus vào lỗi
//                               borderSide: BorderSide(color: Colors.red),
//                               borderRadius: BorderRadius.circular(10),
//                             ),
//                           ),
//                           validator: (value) {
//                             if (value == null || value.isEmpty) {
//                               return 'Email không được để trống';
//                             }
//                             if (!RegExp(
//                                     r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$")
//                                 .hasMatch(value)) {
//                               return 'Email không hợp lệ';
//                             }
//                             return null;
//                           },
//                         ),
//                         SizedBox(height: 24),
//                         Text(
//                           'PASSWORD',
//                           style: GoogleFonts.sen().copyWith(fontSize: 13),
//                         ),
//                         SizedBox(height: 8),
//                         TextFormField(
//                           // 🔹 Thay CustomPasswordField thành TextFormField
//                           controller: _passwordController,
//                           focusNode: _passwordFocusNode,
//                           obscureText: true, // Ẩn password
//                           decoration: InputDecoration(
//                             fillColor: AppColors.lightGrey,
//                             filled: true,
//                             hintText: 'Enter your password',
//                             hintStyle:
//                                 GoogleFonts.sen().copyWith(color: Colors.grey),
//                             enabledBorder: OutlineInputBorder(
//                               borderSide: BorderSide.none,
//                               borderRadius: BorderRadius.circular(10),
//                             ),
//                             focusedBorder: OutlineInputBorder(
//                               borderSide: BorderSide.none,
//                               borderRadius: BorderRadius.circular(10),
//                             ),
//                           ),
//                           validator: (value) {
//                             // 🔹 Thêm validation
//                             _validateEmail(value!);
//                           },
//                         ),
//                         SizedBox(height: 24),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             CustomCheckBox(),
//                             InkWell(
//                               onTap: () {
//                                 context.push(RoutersPath.forgotPassword);
//                                 _emailController.clear();
//                                 _passwordController.clear();
//                               },
//                               child: Text(
//                                 'Forgot Password',
//                                 style: GoogleFonts.sen().copyWith(
//                                   color: AppColors.primary,
//                                   fontSize: 14,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                         SizedBox(height: 29),
//                         ElevatedButton(
//                           style: ElevatedButton.styleFrom(
//                             minimumSize: Size(double.infinity, 62),
//                           ),
//                           onPressed: () {
//                             if (_formKey.currentState!.validate()) {
//                               // 🔹 Kiểm tra validation trước khi đăng nhập
//                               print("Đăng nhập thành công!");
//                             }
//                           },
//                           child: Text(
//                             'LOG IN',
//                             style: GoogleFonts.sen().copyWith(
//                               fontSize: 14,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.white,
//                             ),
//                           ),
//                         ),
//                         SizedBox(height: 38),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Text(
//                               'Don’t have an account?',
//                               style: GoogleFonts.sen().copyWith(
//                                 color: AppColors.grey,
//                                 fontSize: 16,
//                               ),
//                             ),
//                             TextButton(
//                               onPressed: () {
//                                 context.push(RoutersPath.register);
//                                 _emailController.clear();
//                                 _passwordController.clear();
//                               },
//                               child: Text(
//                                 'SIGN UP',
//                                 style: GoogleFonts.sen().copyWith(
//                                   color: AppColors.primary,
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   String? _validateEmail(String value) {
//     if (value.isEmpty) {
//       return 'Email không được để trống';
//     }
//     if (!RegExp(r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$")
//         .hasMatch(value)) {
//       return 'Email không hợp lệ';
//     }
//     return null;
//   }
// }


import 'package:flutter/material.dart';
import 'package:food_delivery_app/commom/helpers/app_status_bar.dart';
import 'package:food_delivery_app/commom/widgets/checkbox.dart';
import 'package:food_delivery_app/commom/widgets/password_field.dart';
import 'package:food_delivery_app/core/configs/routes/app_routers.dart';
import 'package:food_delivery_app/core/configs/theme/app_color.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _passwordFocusNode = FocusNode();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();

    super.dispose();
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 24),
                      Text(
                        'EMAIL',
                        style: GoogleFonts.sen().copyWith(fontSize: 13),
                      ),
                      SizedBox(height: 8),
                      TextField(
                        controller: _emailController,
                        focusNode: _emailFocusNode,
                        maxLines: 1,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          fillColor: AppColors.lightGrey,
                          filled: true,
                          hintText: 'YourEmail@gmail.com',
                          hintStyle:
                              GoogleFonts.sen().copyWith(color: Colors.grey),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      SizedBox(height: 24),
                      Text(
                        'PASSWORD',
                        style: GoogleFonts.sen().copyWith(fontSize: 13),
                      ),
                      SizedBox(height: 8),
                      CustomPasswordField(
                        controller: _passwordController,
                        focusNode: _passwordFocusNode,
                      ),
                      SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomCheckBox(),
                          InkWell(
                            onTap: () { 
                              context.push(RoutersPath.forgotPassword);
                              _emailController.clear();
                              _passwordController.clear();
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
                        onPressed: () {},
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
                            'Don’t have an account?',
                            style: GoogleFonts.sen().copyWith(
                              color: AppColors.grey,
                              fontSize: 16,
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              context.push(RoutersPath.register);
                              _emailController.clear();
                              _passwordController.clear();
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
        ],
      ),
    );
  }
}