import 'package:flutter/material.dart';
import 'package:flutter_application_2/modules/home/views/home_page.dart';
import 'package:flutter_application_2/core/widgets/button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int currentIndex = 0;

  final List<Map<String, String>> pages = [
    {
      "image": "assets/images/Find food you love vector.png",
      "title": "Find Food You Love",
      "desc":
          "Discover the best foods from over 1,000 restaurants and fast delivery to your doorstep",
    },
    {
      "image": "assets/images/Delivery vector.png",
      "title": "Fast Delivery",
      "desc":
          "Fast delivery to your home, with real-time tracking and smooth experience",
    },
    {
      "image": "assets/images/Live tracking vector.png",
      "title": "Live Tracking",
      "desc": "Track your order live from the restaurant to your door",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _controller,
                onPageChanged: (index) {
                  setState(() {
                    currentIndex = index;
                  });
                },
                itemCount: pages.length,
                itemBuilder: (context, index) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // 🔹 الصورة
                      Image.asset(pages[index]["image"]!),

                      const SizedBox(height: 30),

                      // 🔹 العنوان
                      Text(
                        pages[index]["title"]!,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      // 🔹 الوصف
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30),
                        child: Text(
                          pages[index]["desc"]!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ),

                      const SizedBox(height: 30),

                      // 🔹 dots
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(pages.length, (dotIndex) {
                          return Container(
                            margin: const EdgeInsets.all(4),
                            width: currentIndex == dotIndex ? 10 : 6,
                            height: currentIndex == dotIndex ? 10 : 6,
                            decoration: BoxDecoration(
                              color: currentIndex == dotIndex
                                  ? const Color(0xFFFC6011)
                                  : Colors.grey,
                              shape: BoxShape.circle,
                            ),
                          );
                        }),
                      ),

                      const SizedBox(height: 40),

                     
                      if (currentIndex == pages.length - 1)
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: AppButton(
                            text: "Get Started",
                            onPressed: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => HomePage(),
                                ),
                              );
                            },
                          ),
                        ),

                      const SizedBox(height: 40),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
