import 'package:flutter/material.dart';
import 'package:flutter_application_2/modules/home/views/home_page.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class OrderSuccessPage extends StatelessWidget {
  const OrderSuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255), // dark blue

      body: Stack(
        children: [
          /// BACKGROUND DECORATIONS (sparkles)
          Positioned(top: 80, left: 40, child: _sparkle()),
          Positioned(top: 140, right: 60, child: _circle()),
          Positioned(bottom: 250, left: 30, child: _sparkle()),
          Positioned(bottom: 300, right: 40, child: _circle()),

          /// MAIN CONTENT
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                /// WALLET + BANKNOTES + CHECK
                Stack(
                  alignment: Alignment.center,
                  clipBehavior: Clip.none,
                  children: [
                    /// BANKNOTES LEFT
                    Positioned(left: -70, child: _moneyStack()),

                    /// BANKNOTES RIGHT
                    Positioned(right: -70, child: _moneyStack()),

                    /// WALLET
                    Container(
                      width: 140,
                      height: 110,
                      decoration: BoxDecoration(
                        color: const Color(0xff142C44),
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: const Icon(
                        Icons.account_balance_wallet,
                        color: Colors.white,
                        size: 60,
                      ),
                    ),

                    /// CHECK BUBBLE
                    Positioned(
                      top: -20,
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: const BoxDecoration(
                          color: Colors.orange,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.check,
                          color: Color(0xff142C44),
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 40),

                /// TEXT
                const Text(
                  "Thank You!",
                  style: TextStyle(
                    color: Color(0xff142C44),
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  "for your order",
                  style: TextStyle(color: Color(0xff142C44), fontSize: 16),
                ),

                const SizedBox(height: 16),

                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 40),
                  child: Text(
                    "Your order is being processed and will be delivered to you as soon as possible.",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white54, fontSize: 13),
                  ),
                ),

                const SizedBox(height: 40),

                /// TRACK BUTTON
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text(
                        "Track My Order",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                /// BACK HOME
                TextButton(
                  onPressed: () {
                    Get.offAll(() => const HomePage());
                  },
                  child: const Text(
                    "Back To Home",
                    style: TextStyle(color: Color(0xff142C44)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 💰 money decoration
  Widget _moneyStack() {
    return Container(
      width: 60,
      height: 90,
      decoration: BoxDecoration(
        color: const Color(0xffF4C542),
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Center(child: Icon(Icons.attach_money, color: Colors.white)),
    );
  }

  /// ✨ sparkle
  Widget _sparkle() {
    return const Icon(Icons.star, color: Colors.orange, size: 18);
  }

  /// 🔘 circle decoration
  Widget _circle() {
    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.orange),
        shape: BoxShape.circle,
      ),
    );
  }
}
