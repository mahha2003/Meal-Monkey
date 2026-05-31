import 'package:flutter/material.dart';
import 'package:flutter_application_2/modules/home/widgets/bottomNavigationBar.dart';
import 'package:flutter_application_2/modules/home/widgets/search_bar_widget.dart';

class DessertsPage extends StatelessWidget {
  const DessertsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final desserts = [
      {
        "name": "French Apple Pie",
        "image":
            "assets/images/food-photographer-david-fedulov-hAUyjrUb-s8-unsplash.png",
        "rating": "4.9",
        "restaurant": "Minute by tuk tuk",
        "category": "Desserts",
      },
      {
        "name": "Dark Chocolate Cake",
        "image": "assets/images/max-panama-AWFYboL6BE4-unsplash.png",
        "rating": "4.7",
        "restaurant": "Cakes by Tella",
        "category": "Desserts",
      },
      {
        "name": "Street Shake",
        "image": "assets/images/muhammad-usman-OSpvTwWvjmU-unsplash.png",
        "rating": "4.9",
        "restaurant": "Café Racer",
        "category": "Desserts",
      },
      {
        "name": "Fudgy Chewy Brownies",
        "image": "assets/images/gita-krishnamurti-6LXGXGNYn24-unsplash.png",
        "rating": "4.9",
        "restaurant": "Minute by tuk tuk",
        "category": "Desserts",
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: const CustomBottomNavBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 20),

              /// HEADER
              Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back_ios),
                  ),
                  const Expanded(
                    child: Text(
                      "Desserts",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 40),
                ],
              ),

              const SizedBox(height: 20),

              /// SEARCH BAR
              const SearchBarWidget(),

              const SizedBox(height: 25),

              /// LIST
              Expanded(
                child: ListView.builder(
                  itemCount: desserts.length,
                  itemBuilder: (context, index) {
                    final item = desserts[index];

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 30),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          /// IMAGE
                          ClipRRect(
                            borderRadius: BorderRadius.circular(20),

                            child: Image.asset(
                              item["image"]!,
                              width: double.infinity,
                              height: 220,
                              fit: BoxFit.cover,
                            ),
                          ),

                          const SizedBox(height: 12),

                          /// TITLE
                          Text(
                            item["name"]!,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: Color(0xff4A4B4D),
                            ),
                          ),

                          const SizedBox(height: 6),

                          /// DETAILS
                          Row(
                            children: [
                              const Icon(
                                Icons.star,
                                color: Color(0xFFFC6011),
                                size: 18,
                              ),

                              const SizedBox(width: 4),

                              Text(
                                item["rating"]!,
                                style: const TextStyle(
                                  color: Color(0xFFFC6011),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),

                              const SizedBox(width: 8),

                              Expanded(
                                child: Text(
                                  "${item["restaurant"]!} • ${item["category"]!}",
                                  style: const TextStyle(
                                    color: Color(0xffB6B7B7),
                                    fontSize: 13,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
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
