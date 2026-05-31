import 'package:flutter/material.dart';
import 'package:flutter_application_2/core/widgets/text_field.dart';
import 'package:flutter_application_2/modules/home/widgets/bottomNavigationBar.dart';

final nameController = TextEditingController(text: "Emilia Clarke");
final emailController = TextEditingController(text: "emiliaclarke@email.com");
final mobileController = TextEditingController(text: "+94 77 123 4567");
final addressController = TextEditingController(
  text: "No 23, 6th Lane, Colombo 03",
);
final passwordController = TextEditingController(text: "12345678");
final confirmPasswordController = TextEditingController(text: "12345678");

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: const CustomBottomNavBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                const SizedBox(height: 20),

                /// HEADER
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Profile",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff4A4B4D),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.shopping_cart,
                        size: 28,
                        color: Color(0xff4A4B4D),
                      ),
                      onPressed: () {},
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                /// PROFILE IMAGE WITH CAMERA OVERLAY
                Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    const CircleAvatar(
                      radius: 65,
                      backgroundImage: AssetImage(
                        "assets/images/NoPath-Copy(14).png",
                      ),
                    ),
                    Container(
                      height: 130,
                      width: 130,
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.15),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const Positioned(
                      bottom: 12,
                      child: Icon(
                        Icons.camera_alt_outlined,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                /// EDIT PROFILE LINK
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.edit, size: 14, color: Color(0xFFFC6011)),
                    const SizedBox(width: 5),
                    Text(
                      "Edit Profile",
                      style: TextStyle(
                        fontSize: 12,
                        color: const Color(0xFFFC6011).withOpacity(0.9),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                /// PROFILE GREETINGS
                Text(
                  "Hi there Emilia!",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w300,
                    color: const Color(0xff4A4B4D),
                  ),
                ),

                const SizedBox(height: 4),

                GestureDetector(
                  onTap: () {},
                  child: const Text(
                    "Sign Out",
                    style: TextStyle(
                      color: Color(0xff7C7D7E),
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

                const SizedBox(height: 35),

                /// INPUT PROFILE FIELDS
                AppTextField(hintText: "Name", controller: nameController),

                const SizedBox(height: 15),

                AppTextField(hintText: "Email", controller: emailController),

                const SizedBox(height: 15),

                AppTextField(
                  hintText: "Mobile No",
                  controller: mobileController,
                ),

                const SizedBox(height: 15),

                AppTextField(
                  hintText: "Address",
                  controller: addressController,
                ),

                const SizedBox(height: 15),

                AppTextField(
                  hintText: "Password",
                  controller: passwordController,
                  obscureText: true,
                ),

                const SizedBox(height: 15),

                AppTextField(
                  hintText: "Confirm Password",
                  controller: confirmPasswordController,
                  obscureText: true,
                ),

                const SizedBox(height: 20),

                /// SAVE BUTTON
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFC6011),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      "Save",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 25),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// CUSTOM ROW FIELD REPLICATING THE MOCKUP DESIGN
class ProfileInputField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final bool obscureText;

  const ProfileInputField({
    super.key,
    required this.label,
    required this.controller,
    this.obscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),

      decoration: BoxDecoration(
        color: const Color(0xFFF2F2F2),
        borderRadius: BorderRadius.circular(35),
      ),

      child: TextField(
        controller: controller,
        obscureText: obscureText,

        decoration: InputDecoration(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 28,
            vertical: 18,
          ),

          border: InputBorder.none,

          labelText: label,

          labelStyle: const TextStyle(color: Color(0xFFB6B7B7), fontSize: 12),
        ),

        style: const TextStyle(
          color: Color(0xFF4A4B4D),
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
