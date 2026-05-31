import 'package:flutter/material.dart';
import 'package:flutter_application_2/modules/home/widgets/bottomNavigationBar.dart';

class InboxPage extends StatelessWidget {
  const InboxPage({super.key});

  @override
  Widget build(BuildContext context) {
    final messages = [
      {
        "date": "6th July",
        "title": "MealMonkey Promotions",
        "message": "Lorem ipsum dolor sit amet, consectetur",
      },
      {
        "date": "6th July",
        "title": "MealMonkey Promotions",
        "message": "Lorem ipsum dolor sit amet, consectetur",
      },
      {
        "date": "5th July",
        "title": "MealMonkey Promotions",
        "message": "Lorem ipsum dolor sit amet, consectetur",
      },
      {
        "date": "5th July",
        "title": "MealMonkey Promotions",
        "message": "Lorem ipsum dolor sit amet, consectetur",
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

                  const Text(
                    "Inbox",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff4A4B4D),
                    ),
                  ),

                  const Spacer(),

                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.shopping_cart_outlined,
                      color: Color(0xff4A4B4D),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              Expanded(
                child: ListView.separated(
                  itemCount: messages.length,

                  separatorBuilder: (_, __) =>
                      Divider(color: Colors.grey.shade200, height: 30),

                  itemBuilder: (context, index) {
                    final item = messages[index];

                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        /// ORANGE DOT
                        Container(
                          margin: const EdgeInsets.only(top: 8),
                          width: 10,
                          height: 10,
                          decoration: const BoxDecoration(
                            color: Color(0xFFFC6011),
                            shape: BoxShape.circle,
                          ),
                        ),

                        const SizedBox(width: 15),

                        /// MESSAGE
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Text(
                                item["title"]!,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xff4A4B4D),
                                ),
                              ),

                              const SizedBox(height: 5),

                              Text(
                                item["message"]!,
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: Color(0xff7C7D7E),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 10),

                        /// DATE + STAR
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,

                          children: [
                            Text(
                              item["date"]!,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Color(0xffB6B7B7),
                              ),
                            ),

                            const SizedBox(height: 10),

                            const Icon(
                              Icons.star_border,
                              color: Color(0xffB6B7B7),
                            ),
                          ],
                        ),
                      ],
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
