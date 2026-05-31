import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_application_2/core/widgets/button.dart';
import 'package:flutter_application_2/core/widgets/text_field.dart';

class NewPasswordPage extends StatefulWidget {
  const NewPasswordPage({super.key});

  @override
  State<NewPasswordPage> createState() => _NewPasswordPageState();
}

class _NewPasswordPageState extends State<NewPasswordPage> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: size.height),

            child: IntrinsicHeight(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: size.width * 0.08),

                child: Column(
                  children: [
                    SizedBox(height: size.height * 0.08),

                    // 🔹 TITLE
                    Text(
                      'New Password',
                      textAlign: TextAlign.center,

                      style: TextStyle(
                        fontSize: size.width * 0.075,
                        fontWeight: FontWeight.w300,
                        color: const Color(0xff4A4B4D),
                      ),
                    ),

                    SizedBox(height: size.height * 0.015),

                    // 🔹 DESCRIPTION
                    Text(
                      "Please enter your new password and confirm it",
                      textAlign: TextAlign.center,

                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: size.width * 0.035,
                        height: 1.5,
                      ),
                    ),

                    SizedBox(height: size.height * 0.06),

                    // 🔹 NEW PASSWORD
                    const AppTextField(
                      hintText: "New Password",
                      obscureText: true,
                    ),

                    SizedBox(height: size.height * 0.03),

                    // 🔹 CONFIRM PASSWORD
                    const AppTextField(
                      hintText: "Confirm Password",
                      obscureText: true,
                    ),

                    SizedBox(height: size.height * 0.04),

                    // 🔹 BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: size.height * 0.07,

                      child: AppButton(
                        text: "Next",

                        onPressed: () {
                          // 🔥 مثال باستخدام GetX
                          // Get.to(() => const HomePage());

                          Get.snackbar(
                            "Success",
                            "Password Updated Successfully",
                            snackPosition: SnackPosition.BOTTOM,
                            backgroundColor: const Color(0xFFFC6011),
                            colorText: Colors.white,
                          );
                        },
                      ),
                    ),

                    SizedBox(height: size.height * 0.04),

                    // 🔹 RESEND
                    Padding(
                      padding: EdgeInsets.only(bottom: size.height * 0.03),

                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [
                          Text(
                            "Didn't Receive? ",
                            style: TextStyle(
                              color: const Color(0xff7C7D7E),
                              fontSize: size.width * 0.036,
                            ),
                          ),

                          GestureDetector(
                            onTap: () {},

                            child: Text(
                              'Click Here',
                              style: TextStyle(
                                color: const Color(0xFFFC6011),
                                fontWeight: FontWeight.bold,
                                fontSize: size.width * 0.036,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Spacer(),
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
