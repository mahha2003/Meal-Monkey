import 'package:flutter/material.dart';
import 'package:flutter_application_2/modules/home/widgets/bottomNavigationBar.dart';
import 'package:flutter_application_2/modules/more/about_us_page.dart';
import 'package:flutter_application_2/modules/more/inbox_page.dart';
import 'package:flutter_application_2/modules/more/myorders/myorders_page.dart';
import 'package:flutter_application_2/modules/more/payment/payment_details_page.dart';
import 'package:get/get.dart';
import 'package:flutter_application_2/modules/more/notifications_page.dart';

class MorePage extends StatelessWidget {
  const MorePage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      {"title": "Payment Details", "icon": Icons.payments_outlined},
      {"title": "My Orders", "icon": Icons.shopping_bag_outlined},
      {
        "title": "Notifications",
        "icon": Icons.notifications_none,
        "badge": "15",
      },
      {"title": "Inbox", "icon": Icons.mail_outline},
      {"title": "About Us", "icon": Icons.info_outline},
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
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "More",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff4A4B4D),
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.shopping_cart_outlined,
                      size: 28,
                      color: Color(0xff4A4B4D),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              Expanded(
                child: ListView.separated(
                  itemCount: items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 15),

                  itemBuilder: (context, index) {
                    final item = items[index];

                    return InkWell(
                      borderRadius: BorderRadius.circular(12),

                      onTap: () {
                        final title = item["title"] as String;

                        switch (title) {
                          case "Inbox":
                            Get.to(() => const InboxPage());
                            break;

                          case "Notifications":
                            Get.to(() => const NotificationsPage());
                            break;

                          case "Payment Details":
                            Get.to(() => const PaymentDetailsPage());
                            break;

                          case "My Orders":
                            Get.to(() => const MyOrdersPage());
                            break;

                          case "About Us":
                            Get.to(() => const AboutUsPage());
                            break;
                        }
                      },

                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),

                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),

                        child: Row(
                          children: [
                            Stack(
                              children: [
                                Container(
                                  width: 50,
                                  height: 50,

                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade200,
                                    shape: BoxShape.circle,
                                  ),

                                  child: Icon(
                                    item["icon"] as IconData,
                                    color: const Color(0xff4A4B4D),
                                  ),
                                ),

                                if (item.containsKey("badge"))
                                  Positioned(
                                    right: 0,
                                    top: 0,

                                    child: Container(
                                      width: 18,
                                      height: 18,

                                      decoration: const BoxDecoration(
                                        color: Colors.red,
                                        shape: BoxShape.circle,
                                      ),

                                      child: const Center(
                                        child: Text(
                                          "15",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),

                            const SizedBox(width: 15),

                            Expanded(
                              child: Text(
                                item["title"] as String,
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Color(0xff4A4B4D),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),

                            const Icon(
                              Icons.arrow_forward_ios,
                              size: 16,
                              color: Colors.grey,
                            ),
                          ],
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
