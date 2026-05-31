import 'package:flutter/material.dart';
import 'package:flutter_application_2/modules/home/widgets/bottomNavigationBar.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      {
        "title": "Your orders have been picked up",
        "time": "Now",
      },
      {
        "title": "Your order has been delivered",
        "time": "1 h ago",
      },
      {
        "title": "Lorem ipsum dolor sit amet, consectetur",
        "time": "3 h ago",
      },
      {
        "title": "Lorem ipsum dolor sit amet, consectetur",
        "time": "5 h ago",
      },
      {
        "title": "Lorem ipsum dolor sit amet, consectetur",
        "time": "05 Jun 2025",
      },
      {
        "title": "Lorem ipsum dolor sit amet, consectetur",
        "time": "12 May 2025",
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
                    "Notifications",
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
                  itemCount: notifications.length,

                  separatorBuilder: (_, __) =>
                      Divider(color: Colors.grey.shade200),

                  itemBuilder: (context, index) {
                    final item = notifications[index];

                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        /// ORANGE DOT
                        Container(
                          margin: const EdgeInsets.only(top: 6),
                          width: 10,
                          height: 10,
                          decoration: const BoxDecoration(
                            color: Color(0xFFFC6011),
                            shape: BoxShape.circle,
                          ),
                        ),

                        const SizedBox(width: 15),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Text(
                                item["title"]!,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xff4A4B4D),
                                ),
                              ),

                              const SizedBox(height: 5),

                              const Text(
                                "Lorem ipsum dolor sit amet, consectetur adipiscing elit.",
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Color(0xff7C7D7E),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 10),

                        Text(
                          item["time"]!,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xffB6B7B7),
                          ),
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