import 'package:flutter/material.dart';
import 'package:flutter_application_2/modules/more/myorders/address_page.dart';

class MyOrdersPage extends StatelessWidget {
  const MyOrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      {
        "name": "Beef Burger x1",
        "price": 16,
        "image": "assets/images/ilya-mashkov-_qxbJUr9RqI-unsplash.png",
      },
      {
        "name": "Classic Burger x1",
        "price": 14,
        "image": "assets/images/ilya-mashkov-_qxbJUr9RqI-unsplash.png",
      },
      {
        "name": "Cheese Chicken Burger x1",
        "price": 17,
        "image": "assets/images/ilya-mashkov-_qxbJUr9RqI-unsplash.png",
      },
      {
        "name": "Chicken Legs Basket x1",
        "price": 15,
        "image": "assets/images/ilya-mashkov-_qxbJUr9RqI-unsplash.png",
      },
      {
        "name": "French Fries Large x1",
        "price": 6,
        "image": "assets/images/ilya-mashkov-_qxbJUr9RqI-unsplash.png",
      },
    ];

    int subtotal = items.fold(0, (sum, item) => sum + (item["price"] as int));
    int delivery = 2;
    int total = subtotal + delivery;

    return Scaffold(
      backgroundColor: const Color(0xffF6F6F6),

      appBar: AppBar(
        title: const Text("My Orders"),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xff4A4B4D),
        elevation: 0,
      ),

      body: Column(
        children: [
          const SizedBox(height: 10),

          /// ITEMS LIST
          Expanded(
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              itemCount: items.length,
              padding: const EdgeInsets.all(16),
              itemBuilder: (context, index) {
                final item = items[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      /// IMAGE PLACE
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.grey.shade200,
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            item["image"].toString(),
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(Icons.image_not_supported);
                            },
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      /// NAME
                      Expanded(
                        child: Text(
                          item["name"].toString(),
                          style: const TextStyle(fontSize: 15),
                        ),
                      ),

                      /// PRICE
                      Text(
                        "\$${item["price"]}",
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Color(0xFFFC6011),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          /// SUMMARY
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Delivery Instructions",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),

                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text("Add Notes"),
                ),

                const SizedBox(height: 20),

                _row("Subtotal", subtotal),
                _row("Delivery Cost", delivery),
                const Divider(),
                _row("Total", total, isTotal: true),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ChangeAddressPage(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFC6011),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      "Checkout",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(String title, int value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            "\$$value",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: isTotal ? const Color(0xFFFC6011) : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
