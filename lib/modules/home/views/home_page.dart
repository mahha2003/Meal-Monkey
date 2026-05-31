import 'package:flutter/material.dart';
import 'package:flutter_application_2/core/utils/app_sizes.dart';

import 'package:flutter_application_2/modules/home/widgets/bottomNavigationBar.dart';
import 'package:flutter_application_2/modules/home/widgets/categories_section.dart';
import 'package:flutter_application_2/modules/home/widgets/home_header.dart';
import 'package:flutter_application_2/modules/home/widgets/search_bar_widget.dart';
import 'package:flutter_application_2/modules/home/widgets/section_title.dart';

import '../widgets/popular_restaurants_section.dart';
import '../widgets/most_popular_card.dart';
import '../widgets/recent_item_card.dart';

// 👇 أضفنا صفحة التفاصيل
import 'pizza_details_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Map<String, String>> categories = [
    {
      "image": "assets/images/alireza-etemadi-9G_oJBKwi1c-unsplash.png",
      "title": "Offers",
    },
    {
      "image": "assets/images/haryo-setyadi-yvzzemH8-J0-unsplash.png",
      "title": "Sri Lankan",
    },
    {
      "image": "assets/images/jakub-kapusnak-tEVisOXz26Y-unsplash.png",
      "title": "Italian",
    },
    {
      "image": "assets/images/shreyak-singh-0j4bisyPo3M-unsplash.png",
      "title": "Indian",
    },
  ];

  final List<Map<String, String>> restaurants = [
    {
      "image":
          "assets/images/aurelien-lemasson-theobald-x00CzBt4Dfk-unsplash.png",
      "name": "Minute by tuk tuk",
      "rating": "4.9",
      "type": "(124 ratings) Café • Western Food",
    },
    {
      "image": "assets/images/heather-ford-teuvnOXOGVo-unsplash.png",
      "name": "Cafe de Noir",
      "rating": "4.7",
      "type": "(124 ratings) Café • Western Food",
    },
    {
      "image": "assets/images/prakash-meghani-07bBNmiV7ag-unsplash.png",
      "name": "Bakes by Tella",
      "rating": "4.7",
      "type": "(124 ratings) Café • Western Food",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: const CustomBottomNavBar(),

      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// HEADER
              Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSizes.wp(0.05)),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HomeHeader(),
                    SizedBox(height: 30),
                    SearchBarWidget(),
                  ],
                ),
              ),

              SizedBox(height: AppSizes.hp(0.035)),

              /// CATEGORIES
              CategoriesSection(categories: categories),

              SizedBox(height: AppSizes.hp(0.04)),

              const SectionTitle(title: "Popular Restaurants"),

              SizedBox(height: AppSizes.hp(0.025)),

              PopularRestaurantsSection(restaurants: restaurants),

              SizedBox(height: AppSizes.hp(0.03)),

              const SectionTitle(title: "Most Popular"),

              SizedBox(height: AppSizes.hp(0.02)),

              /// MOST POPULAR
              SizedBox(
                height: AppSizes.hp(0.33),
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.only(left: AppSizes.wp(0.05)),
                  children: const [
                    MostPopularCard(
                      image: "assets/images/popular1.png",
                      title: "Café De Bambaa",
                      subtitle: "Cafe • Western Food",
                      rating: "4.9",
                    ),
                    MostPopularCard(
                      image: "assets/images/popular2.png",
                      title: "Burger by Bella",
                      subtitle: "Fast Food • Burger",
                      rating: "4.8",
                    ),
                  ],
                ),
              ),

              SizedBox(height: AppSizes.hp(0.03)),

              const SectionTitle(title: "Recent Items"),

              SizedBox(height: AppSizes.hp(0.02)),

              /// RECENT ITEMS
              Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSizes.wp(0.05)),
                child: Column(
                  children: [
                    /// 🔥 FIRST ITEM CLICKABLE (PIZZA)
                    InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const PizzaDetailsPage(),
                          ),
                        );
                      },
                      child: const RecentItemCard(
                        image: "assets/images/recent1.png",
                        title: "Mulberry Pizza by Josh",
                        category: "Café • Western Food",
                        rating: "4.9",
                        ratingCount: "124",
                      ),
                    ),

                    const RecentItemCard(
                      image: "assets/images/recent2.png",
                      title: "Barita",
                      category: "Café • Coffee",
                      rating: "4.9",
                      ratingCount: "124",
                    ),

                    const RecentItemCard(
                      image: "assets/images/recent3.png",
                      title: "Pizza Rush Hour",
                      category: "Café • Italian Food",
                      rating: "4.9",
                      ratingCount: "124",
                    ),
                  ],
                ),
              ),

              SizedBox(height: AppSizes.hp(0.04)),
            ],
          ),
        ),
      ),
    );
  }
}
