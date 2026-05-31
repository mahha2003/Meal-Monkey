import 'package:flutter/material.dart';
import 'package:flutter_application_2/modules/menu/menu_screen.dart';
import 'package:flutter_application_2/modules/more/more-page.dart';
import 'package:get/get.dart';
import 'package:flutter_application_2/modules/offers/offers_page.dart';
import 'package:flutter_application_2/modules/home/views/home_page.dart';
import 'package:flutter_application_2/modules/profile/profile_page.dart';

class CustomBottomNavBar extends StatefulWidget {
  const CustomBottomNavBar({super.key});

  @override
  State<CustomBottomNavBar> createState() => _CustomBottomNavBarState();
}

class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
  int selectedIndex = 4;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Container(
      height: 80,

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),

      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,

        children: [
          /// 🔥 NAVIGATION ITEMS
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,

            children: [
              navItem(
                icon: Icons.grid_view_rounded,
                label: "Menu",
                index: 0,

                onTap: () {
                  setState(() {
                    selectedIndex = 0;
                  });

                  Get.to(() => const MenuPage());
                },
              ),

              navItem(
                icon: Icons.shopping_bag_outlined,
                label: "Offers",
                index: 1,

                onTap: () {
                  setState(() {
                    selectedIndex = 1;
                  });
                  Get.to(() => const OffersPage());
                },
              ),

              SizedBox(width: width * 0.18),

              navItem(
                icon: Icons.person_outline,
                label: "Profile",
                index: 2,

                onTap: () {
                  setState(() {
                    selectedIndex = 2;
                  });
                  Get.to(() => const ProfilePage());
                },
              ),

              navItem(
                icon: Icons.menu,
                label: "More",
                index: 3,

                onTap: () {
                  setState(() {
                    selectedIndex = 3;
                  });
                  Get.to(() => const MorePage());
                },
              ),
            ],
          ),

          /// 🔥 HOME BUTTON
          Positioned(
            top: -25,

            child: GestureDetector(
              onTap: () {
                setState(() {
                  selectedIndex = 4;
                });

                Get.offAll(() => const HomePage());
              },

              child: Container(
                width: 65,
                height: 65,

                decoration: BoxDecoration(
                  color: const Color(0xFFFC6011),
                  shape: BoxShape.circle,

                  boxShadow: [
                    BoxShadow(
                      color: Colors.orange.withOpacity(0.4),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),

                child: const Icon(Icons.home, color: Colors.white, size: 32),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget navItem({
    required IconData icon,
    required String label,
    required int index,
    required VoidCallback onTap,
  }) {
    bool isSelected = selectedIndex == index;

    return GestureDetector(
      onTap: onTap,

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          Icon(icon, color: isSelected ? const Color(0xFFFC6011) : Colors.grey),

          const SizedBox(height: 4),

          Text(
            label,

            style: TextStyle(
              fontSize: 12,

              color: isSelected ? const Color(0xFFFC6011) : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
