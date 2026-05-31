import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutter_application_2/modules/auth/views/forget_password_page.dart';
import 'package:flutter_application_2/modules/home/views/home_page.dart';
import 'package:flutter_application_2/modules/auth/views/signUp_page1.dart';
import 'package:flutter_application_2/core/widgets/button.dart';
import 'package:flutter_application_2/core/widgets/text_field.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    // 🔥 Responsive values
    final sizew = MediaQuery.of(context).size.width;
    final sizeh = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: sizeh),

            child: IntrinsicHeight(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: sizew * 0.1),

                child: Column(
                  children: [
                    SizedBox(height: sizeh * 0.08),

                    // 🔹 Title
                    Text(
                      'Login',

                      style: TextStyle(
                        fontSize: sizew * 0.08,
                        fontWeight: FontWeight.w300,
                      ),
                    ),

                    SizedBox(height: sizeh * 0.01),

                    Text(
                      'Add your details to login',

                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: sizew * 0.035,
                      ),
                    ),

                    SizedBox(height: sizeh * 0.05),

                    // 🔹 Email
                    const AppTextField(hintText: "Your Email"),

                    SizedBox(height: sizeh * 0.03),

                    // 🔹 Password
                    const AppTextField(hintText: "Password", obscureText: true),

                    SizedBox(height: sizeh * 0.03),

                    // 🔹 Login Button
                    AppButton(
                      text: "Login",

                      onPressed: () {
                        Get.to(() => const HomePage());
                      },
                    ),

                    SizedBox(height: sizeh * 0.02),

                    // 🔹 Forgot Password
                    GestureDetector(
                      onTap: () {
                        Get.to(() => const ForgetPasswordPage());
                      },

                      child: Text(
                        'Forgot your password?',

                        style: TextStyle(
                          color: const Color(0xff7C7D7E),
                          fontSize: sizew * 0.035,
                        ),
                      ),
                    ),

                    SizedBox(height: sizeh * 0.08),

                    // 🔹 Divider Text
                    Text(
                      "or Login With",

                      style: TextStyle(
                        color: const Color(0xff7C7D7E),
                        fontSize: sizew * 0.035,
                      ),
                    ),

                    SizedBox(height: sizeh * 0.03),

                    // 🔵 Facebook Button
                    SizedBox(
                      width: double.infinity,
                      height: sizeh * 0.07,

                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xff367FC0),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),

                        onPressed: () {},

                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,

                          children: [
                            Icon(
                              Icons.facebook,
                              color: Colors.white,
                              size: sizew * 0.06,
                            ),

                            SizedBox(width: sizew * 0.02),

                            Text(
                              "Login with Facebook",

                              style: TextStyle(
                                color: Colors.white,
                                fontSize: sizew * 0.038,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: sizeh * 0.02),

                    // 🔴 Google Button
                    SizedBox(
                      width: double.infinity,
                      height: sizeh * 0.07,

                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),

                        onPressed: () {},

                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,

                          children: [
                            Icon(
                              Icons.g_mobiledata,
                              color: Colors.white,
                              size: sizew * 0.09,
                            ),

                            SizedBox(width: sizew * 0.02),

                            Text(
                              "Login with Google",

                              style: TextStyle(
                                color: Colors.white,
                                fontSize: sizew * 0.038,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const Spacer(),

                    // 🔹 Bottom Text
                    Padding(
                      padding: EdgeInsets.only(bottom: sizeh * 0.03),

                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [
                          Text(
                            "Don't have an Account? ",

                            style: TextStyle(
                              color: const Color(0xff7C7D7E),
                              fontSize: sizew * 0.035,
                            ),
                          ),

                          GestureDetector(
                            onTap: () {
                              Get.to(() => const SignupPage1());
                            },

                            child: Text(
                              'Sign Up',

                              style: TextStyle(
                                color: const Color(0xFFFC6011),
                                fontWeight: FontWeight.bold,
                                fontSize: sizew * 0.037,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
