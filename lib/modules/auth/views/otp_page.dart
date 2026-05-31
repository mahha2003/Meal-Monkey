import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_application_2/modules/auth/views/new_password_page.dart';
import 'package:flutter_application_2/core/widgets/button.dart';
import 'package:flutter_application_2/modules/auth/widgets/otp_fields.dart';

class OtpPage extends StatefulWidget {
  const OtpPage({super.key});

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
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
                      'We have sent an OTP to your Mobile',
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
                      "Please check your mobile number 071*****12 continue to reset your password",
                      textAlign: TextAlign.center,

                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: size.width * 0.036,
                        height: 1.5,
                      ),
                    ),

                    SizedBox(height: size.height * 0.06),

                    // 🔹 OTP FIELD
                    OtpField(
                      length: 4,

                      onCompleted: (code) {
                        // 🔥 هون الكود كامل بينطبع
                        // print("OTP: $code");
                      },
                    ),

                    SizedBox(height: size.height * 0.05),

                    // 🔹 BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: size.height * 0.07,

                      child: AppButton(
                        text: "Send",

                        onPressed: () {
                          // 🔥 GETX NAVIGATION
                          Get.to(() => const NewPasswordPage());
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
                            onTap: () {
                              Get.snackbar(
                                "OTP",
                                "Code Resent Successfully",
                                snackPosition: SnackPosition.BOTTOM,
                                backgroundColor: const Color(0xFFFC6011),
                                colorText: Colors.white,
                              );
                            },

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
