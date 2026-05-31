import 'package:flutter/material.dart';
import 'package:flutter_application_2/core/widgets/button.dart';
import 'package:get/get.dart';

import 'package:flutter_application_2/modules/auth/views/signUp_page1.dart';
// import 'package:get_x/get_core/src/get_main.dart' hide Get;
// import 'package:get_x/get_navigation/src/extension_navigation.dart';
import 'login_page.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 🔥 Responsive values
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          child: SizedBox(
            height: height,

            child: Column(
              children: [
                // 🔥 TOP SECTION
                Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.bottomCenter,

                  children: [
                    // 🔥 ORANGE BACKGROUND
                    Container(
                      height: height * 0.30,
                      width: double.infinity,

                      decoration: BoxDecoration(
                        color: const Color(0xFFFC6011),

                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(width * 0.1),
                          bottomRight: Radius.circular(width * 0.1),
                        ),

                        image: const DecorationImage(
                          image: AssetImage(
                            "assets/images/Background objects.png",
                          ),
                          fit: BoxFit.cover,
                          opacity: 1,
                        ),
                      ),
                    ),

                    // 🔥 LOGO
                    Positioned(
                      bottom: -width * 0.13,

                      child: Container(
                        width: width * 0.26,
                        height: width * 0.26,

                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),

                        child: Padding(
                          padding: EdgeInsets.all(width * 0.025),

                          child: Image.asset("assets/images/Monkey face.png"),
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: height * 0.08),

                // 🔹 APP NAME
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Meal',

                        style: TextStyle(
                          fontSize: width * 0.085,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFFFC6011),
                        ),
                      ),

                      TextSpan(
                        text: 'Monkey',

                        style: TextStyle(
                          fontSize: width * 0.085,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: height * 0.008),

                Text(
                  'FOOD DELIVERY',

                  style: TextStyle(
                    letterSpacing: 2,
                    color: Colors.grey,
                    fontSize: width * 0.03,
                  ),
                ),

                SizedBox(height: height * 0.05),

                // 🔹 DESCRIPTION
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.1),

                  child: Text(
                    'Discover the best foods from over 1,000 restaurants and fast delivery to your doorstep',

                    textAlign: TextAlign.center,

                    style: TextStyle(
                      color: const Color(0xFF7C7D7E),
                      fontSize: width * 0.036,
                      height: 1.5,
                    ),
                  ),
                ),

                const Spacer(),

                // 🔹 BUTTONS
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.1),

                  child: Column(
                    children: [
                      // 🔸 LOGIN BUTTON
                      SizedBox(
                        width: double.infinity,
                        height: height * 0.07,

                        child: AppButton(
                          text: "Login",

                          onPressed: () {
                            Get.to(() => const LoginPage());
                          },
                        ),
                      ),

                      SizedBox(height: height * 0.025),

                      // 🔸 SIGN UP BUTTON
                      SizedBox(
                        width: double.infinity,
                        height: height * 0.07,

                        child: OutlinedButton(
                          onPressed: () {
                            Get.to(() => const SignupPage1());
                          },

                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Color(0xFFFC6011)),

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),

                          child: Text(
                            "Create an Account",

                            style: TextStyle(
                              color: const Color(0xFFFC6011),
                              fontSize: width * 0.04,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: height * 0.05),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
