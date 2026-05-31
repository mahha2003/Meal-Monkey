import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutter_application_2/modules/auth/views/login_page.dart';
import 'package:flutter_application_2/modules/onboarding/views/onboarding_screen.dart';

import 'package:flutter_application_2/core/widgets/button.dart';
import 'package:flutter_application_2/core/widgets/text_field.dart';

class SignupPage1 extends StatefulWidget {
  const SignupPage1({super.key});

  @override
  State<SignupPage1> createState() => _SignupPage1State();
}

class _SignupPage1State extends State<SignupPage1> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: size.height),

            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.08),

              child: Column(
                children: [
                  SizedBox(height: size.height * 0.08),

                  // 🔹 TITLE
                  Text(
                    'Sign Up',
                    style: TextStyle(
                      fontSize: size.width * 0.08,
                      fontWeight: FontWeight.w300,
                    ),
                  ),

                  SizedBox(height: size.height * 0.01),

                  Text(
                    'Add your details to Sign Up',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: size.width * 0.035,
                    ),
                  ),

                  SizedBox(height: size.height * 0.05),

                  // 🔹 NAME
                  const AppTextField(hintText: "Name"),

                  SizedBox(height: size.height * 0.025),

                  // 🔹 EMAIL
                  const AppTextField(hintText: "Email"),

                  SizedBox(height: size.height * 0.025),

                  // 🔹 MOBILE
                  const AppTextField(hintText: "Mobile Number"),

                  SizedBox(height: size.height * 0.025),

                  // 🔹 ADDRESS
                  const AppTextField(hintText: "Address"),

                  SizedBox(height: size.height * 0.025),

                  // 🔹 PASSWORD
                  const AppTextField(hintText: "Password", obscureText: true),

                  SizedBox(height: size.height * 0.025),

                  // 🔹 CONFIRM PASSWORD
                  const AppTextField(
                    hintText: "Confirm Password",
                    obscureText: true,
                  ),

                  SizedBox(height: size.height * 0.04),

                  // 🔹 SIGN UP BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: size.height * 0.07,

                    child: AppButton(
                      text: "Sign Up",

                      onPressed: () {
                        Get.to(() => const OnboardingScreen());
                      },
                    ),
                  ),

                  SizedBox(height: size.height * 0.05),

                  // 🔹 LOGIN TEXT
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      Text(
                        "Already have an Account ?",
                        style: TextStyle(
                          color: const Color(0xff7C7D7E),
                          fontSize: size.width * 0.035,
                        ),
                      ),

                      GestureDetector(
                        onTap: () {
                          Get.to(() => const LoginPage());
                        },

                        child: Text(
                          ' Login',
                          style: TextStyle(
                            color: const Color(0xFFFC6011),
                            fontWeight: FontWeight.bold,
                            fontSize: size.width * 0.038,
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: size.height * 0.03),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
