import 'package:flutter/material.dart';
import 'package:flutter_application_2/modules/home/widgets/popular_restaurant_card.dart';

class PopularRestaurantsSection extends StatelessWidget {
  final List<Map<String, String>> restaurants;

  const PopularRestaurantsSection({super.key, required this.restaurants});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: restaurants.map((item) {
        return PopularRestaurantCard(
          image: item["image"]!,
          name: item["name"]!,
          rating: item["rating"]!,
          type: item["type"]!,
        );
      }).toList(),
    );
  }
}
