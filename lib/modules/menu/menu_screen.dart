import 'package:flutter/material.dart';
import 'package:flutter_application_2/modules/home/widgets/bottomNavigationBar.dart';
import 'package:get/get.dart';
import 'package:flutter_application_2/modules/menu/desserts_page.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    final List<Map<String, String>> menuItems = [
      {
        "title": "Food",
        "items": "120 Items",
        "image": "assets/images/davide-cantelli-jpkfc5_d-DI-unsplash.png",
      },
      {
        "title": "Beverages",
        "items": "220 Items",
        "image": "assets/images/allison-griffith-VCXk_bO97VQ-unsplash.png",
      },
      {
        "title": "Desserts",
        "items": "155 Items",
        "image": "assets/images/Mask Group 2190.png",
      },
      {
        "title": "Promotions",
        "items": "25 Items",
        "image": "assets/images/Mask Group 2189.png",
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: const CustomBottomNavBar(),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.02),

              /// 🔥 TOP BAR
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Menu",
                    style: TextStyle(
                      fontSize: width * 0.08,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xff4A4B4D),
                    ),
                  ),
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Icon(
                        Icons.shopping_cart_outlined,
                        size: width * 0.08,
                        color: const Color(0xff4A4B4D),
                      ),
                      Positioned(
                        right: -2,
                        top: -2,
                        child: Container(
                          width: width * 0.03,
                          height: width * 0.03,
                          decoration: const BoxDecoration(
                            color: Color(0xFFFC6011),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              SizedBox(height: height * 0.03),

              /// 🔥 SEARCH BAR
              Container(
                height: height * 0.065,
                padding: EdgeInsets.symmetric(horizontal: width * 0.04),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  children: [
                    Icon(Icons.search, color: Colors.grey, size: width * 0.07),
                    SizedBox(width: width * 0.03),
                    Text(
                      "Search food",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: width * 0.038,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: height * 0.045),

              /// 🔥 MENU LIST WITH IMAGE TILES
              Expanded(
                child: ListView.builder(
                  physics: const BouncingScrollPhysics(),
                  itemCount: menuItems.length,
                  itemBuilder: (context, index) {
                    final item = menuItems[index];

                    return Padding(
                      padding: EdgeInsets.only(bottom: height * 0.02),

                      child: GestureDetector(
                        onTap: () {
                          if (item["title"] == "Desserts") {
                            Get.to(() => const DessertsPage());
                          }
                        },

                        child: Container(
                          height: height * 0.12,

                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),

                            image: DecorationImage(
                              image: AssetImage(item["image"]!),
                              fit: BoxFit.cover,

                              colorFilter: ColorFilter.mode(
                                Colors.black.withOpacity(0.35),
                                BlendMode.darken,
                              ),
                            ),
                          ),

                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: width * 0.06,
                            ),

                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,

                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,

                                  children: [
                                    Text(
                                      item["title"]!,

                                      style: TextStyle(
                                        fontSize: width * 0.055,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),

                                    SizedBox(height: height * 0.005),

                                    Text(
                                      item["items"]!,

                                      style: TextStyle(
                                        fontSize: width * 0.035,
                                        color: Colors.white70,
                                      ),
                                    ),
                                  ],
                                ),

                                Container(
                                  width: width * 0.1,
                                  height: width * 0.1,

                                  decoration: const BoxDecoration(
                                    color: Color(0xFFFC6011),
                                    shape: BoxShape.circle,
                                  ),

                                  child: Icon(
                                    Icons.arrow_forward_ios,
                                    color: Colors.white,
                                    size: width * 0.045,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
