import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_application_2/modules/home/widgets/bottomNavigationBar.dart';

class PaymentDetailsPage extends StatefulWidget {
  const PaymentDetailsPage({super.key});

  @override
  State<PaymentDetailsPage> createState() => _PaymentDetailsPageState();
}

class _PaymentDetailsPageState extends State<PaymentDetailsPage> {
  List<Map<String, String>> cards = [
    {"number": "**** **** **** 2187", "name": "Default Card"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: const CustomBottomNavBar(),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const SizedBox(height: 20),

              /// HEADER
              Row(
                children: [
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: const Icon(Icons.arrow_back_ios),
                  ),

                  const Text(
                    "Payment Details",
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

              const SizedBox(height: 35),

              const Text(
                "Customize your payment method",
                style: TextStyle(
                  fontSize: 15,
                  color: Color(0xff4A4B4D),
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 30),

              /// CASH ON DELIVERY
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 18,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(12),
                ),

                child: Row(
                  children: [
                    const Icon(
                      Icons.payments_outlined,
                      color: Color(0xFFFC6011),
                    ),

                    const SizedBox(width: 15),

                    const Expanded(
                      child: Text(
                        "Cash/Card on delivery",
                        style: TextStyle(
                          fontSize: 15,
                          color: Color(0xff4A4B4D),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),

                    Radio(
                      value: true,
                      groupValue: true,
                      activeColor: const Color(0xFFFC6011),
                      onChanged: (_) {},
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              /// VISA CARD
              Container(
                padding: const EdgeInsets.all(18),

                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(12),
                ),

                child: Column(
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.credit_card,
                          color: Colors.blue,
                          size: 35,
                        ),

                        const SizedBox(width: 15),

                        const Expanded(
                          child: Text(
                            "**** **** **** 2187",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),

                        TextButton(
                          onPressed: () {},

                          child: const Text(
                            "Delete Card",
                            style: TextStyle(
                              color: Color(0xFFFC6011),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              /// ADD CARD BUTTON
              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton.icon(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        bool removable = true;

                        return StatefulBuilder(
                          builder: (context, setDialogState) {
                            return Dialog(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),

                              child: Padding(
                                padding: const EdgeInsets.all(20),

                                child: SingleChildScrollView(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,

                                    children: [
                                      const Text(
                                        "Add Credit/Debit Card",
                                        style: TextStyle(
                                          fontSize: 22,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xff4A4B4D),
                                        ),
                                      ),

                                      const SizedBox(height: 25),

                                      TextField(
                                        decoration: InputDecoration(
                                          hintText: "Card Number",
                                          filled: true,
                                          fillColor: Colors.grey.shade100,
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              30,
                                            ),
                                            borderSide: BorderSide.none,
                                          ),
                                        ),
                                      ),

                                      const SizedBox(height: 15),

                                      Row(
                                        children: [
                                          Expanded(
                                            child: TextField(
                                              decoration: InputDecoration(
                                                hintText: "MM",
                                                filled: true,
                                                fillColor: Colors.grey.shade100,
                                                border: OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(30),
                                                  borderSide: BorderSide.none,
                                                ),
                                              ),
                                            ),
                                          ),

                                          const SizedBox(width: 10),

                                          Expanded(
                                            child: TextField(
                                              decoration: InputDecoration(
                                                hintText: "YY",
                                                filled: true,
                                                fillColor: Colors.grey.shade100,
                                                border: OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(30),
                                                  borderSide: BorderSide.none,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),

                                      const SizedBox(height: 15),

                                      TextField(
                                        decoration: InputDecoration(
                                          hintText: "Security Code",
                                          filled: true,
                                          fillColor: Colors.grey.shade100,
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              30,
                                            ),
                                            borderSide: BorderSide.none,
                                          ),
                                        ),
                                      ),

                                      const SizedBox(height: 15),

                                      TextField(
                                        decoration: InputDecoration(
                                          hintText: "First Name",
                                          filled: true,
                                          fillColor: Colors.grey.shade100,
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              30,
                                            ),
                                            borderSide: BorderSide.none,
                                          ),
                                        ),
                                      ),

                                      const SizedBox(height: 15),

                                      TextField(
                                        decoration: InputDecoration(
                                          hintText: "Last Name",
                                          filled: true,
                                          fillColor: Colors.grey.shade100,
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              30,
                                            ),
                                            borderSide: BorderSide.none,
                                          ),
                                        ),
                                      ),

                                      const SizedBox(height: 20),

                                      Row(
                                        children: [
                                          const Expanded(
                                            child: Text(
                                              "You can remove this card",
                                              style: TextStyle(
                                                color: Color(0xff4A4B4D),
                                              ),
                                            ),
                                          ),

                                          Switch(
                                            value: removable,
                                            activeColor: const Color(
                                              0xFFFC6011,
                                            ),
                                            onChanged: (value) {
                                              setDialogState(() {
                                                removable = value;
                                              });
                                            },
                                          ),
                                        ],
                                      ),

                                      const SizedBox(height: 25),

                                      SizedBox(
                                        width: double.infinity,
                                        height: 55,

                                        child: ElevatedButton.icon(
                                          onPressed: () {
                                            Navigator.pop(context);
                                          },

                                          icon: const Icon(
                                            Icons.add,
                                            color: Colors.white,
                                          ),

                                          label: const Text(
                                            "Add Card",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),

                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: const Color(
                                              0xFFFC6011,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      },
                    );
                  },

                  icon: const Icon(Icons.add, color: Colors.white),

                  label: const Text(
                    "Add Another Credit/Debit Card",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFC6011),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
