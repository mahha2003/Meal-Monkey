import 'package:flutter/material.dart';
import 'package:flutter_application_2/modules/home/widgets/bottomNavigationBar.dart';

class OffersPage extends StatelessWidget {
  const OffersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final offers = [
      {
        "name": "Café de Noires",
        "image": "assets/images/heather.png",
        "rating": "4.9",
      },
      {
        "name": "Isso",
        "image":
            "assets/images/food-photographer-david-fedulov-hAUyjrUb-s8-unsplash.png",
        "rating": "4.9",
      },
      {
        "name": "Cafe Beans",
        "image": "assets/images/nathan-dumlao-zUNs99PGDg0-unsplash.png",
        "rating": "4.9",
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: const CustomBottomNavBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),

              /// HEADER
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Latest Offers",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff4A4B4D),
                      ),
                    ),
                    Stack(
                      children: [
                        const Icon(
                          Icons.shopping_cart_outlined,
                          size: 30,
                          color: Color(0xff4A4B4D),
                        ),
                        Positioned(
                          right: 0,
                          top: 0,
                          child: Container(
                            width: 10,
                            height: 10,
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
              ),

              const SizedBox(height: 10),

              /// SUBTITLE
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Find discounts, Offers special",
                    style: TextStyle(color: Color(0xff7C7D7E), fontSize: 14),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// BUTTON (Smaller and aligned to left)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: SizedBox(
                    width: 190,
                    height: 40,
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
                        "Check Offers",
                        style: TextStyle(fontSize: 14, color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              /// OFFERS LIST
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: offers.length,
                itemBuilder: (context, index) {
                  final item = offers[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 25),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset(
                          item["image"]!,
                          width: double.infinity,
                          height: 220,
                          fit: BoxFit.cover,
                        ),
                        const SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Text(
                            item["name"]!,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: Color(0xff4A4B4D),
                            ),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.star,
                                color: Color(0xFFFC6011),
                                size: 18,
                              ),
                              const SizedBox(width: 5),
                              Text(
                                item["rating"]!,
                                style: const TextStyle(
                                  color: Color(0xFFFC6011),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Text(
                                "(124 ratings)",
                                style: TextStyle(color: Color(0xffB6B7B7)),
                              ),
                              const SizedBox(width: 8),
                              const Expanded(
                                child: Text(
                                  "Café • Western Food",
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(color: Color(0xffB6B7B7)),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
