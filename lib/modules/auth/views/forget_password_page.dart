import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_application_2/modules/auth/views/otp_page.dart';
import 'package:flutter_application_2/core/widgets/button.dart';
import 'package:flutter_application_2/core/widgets/text_field.dart';

class ForgetPasswordPage extends StatefulWidget {
  const ForgetPasswordPage({super.key});

  @override
  State<ForgetPasswordPage> createState() => _ForgetPasswordPageState();
}

class _ForgetPasswordPageState extends State<ForgetPasswordPage> {
  @override
  Widget build(BuildContext context) {
    final sizeW = MediaQuery.of(context).size.width;
    final sizeH = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: sizeH),

            child: IntrinsicHeight(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: sizeW * 0.08),

                child: Column(
                  children: [
                    SizedBox(height: sizeH * 0.1),

                    // 🔹 Title
                    Text(
                      'Reset Password',
                      style: TextStyle(
                        fontSize: sizeW * 0.075,
                        fontWeight: FontWeight.w300,
                        color: const Color(0xff4A4B4D),
                      ),
                    ),

                    SizedBox(height: sizeH * 0.015),

                    // 🔹 Description
                    Text(
                      "Please enter your email to receive a link to create a new password via email",
                      textAlign: TextAlign.center,

                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: sizeW * 0.037,
                        height: 1.5,
                      ),
                    ),

                    SizedBox(height: sizeH * 0.06),

                    // 🔹 Email Field
                    const AppTextField(hintText: "Email"),

                    SizedBox(height: sizeH * 0.04),

                    // 🔹 Send Button
                    AppButton(
                      text: "Send",

                      onPressed: () {
                        Get.to(() => const OtpPage());

                        // 🔥 هون استخدمنا GetX routing
                        // بدل Navigator.push
                      },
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
