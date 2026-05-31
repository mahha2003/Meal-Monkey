import 'package:flutter/material.dart';
import 'package:flutter_application_2/core/utils/app_sizes.dart';

class CategoriesSection extends StatelessWidget {
  final List<Map<String, String>> categories;

  const CategoriesSection({super.key, required this.categories});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSizes.hp(0.15),

      child: ListView.builder(
        scrollDirection: Axis.horizontal,

        padding: EdgeInsets.symmetric(horizontal: AppSizes.wp(0.05)),

        itemCount: categories.length,

        itemBuilder: (context, index) {
          final item = categories[index];

          return Padding(
            padding: EdgeInsets.only(right: AppSizes.wp(0.04)),

            child: Column(
              children: [
                Container(
                  width: AppSizes.wp(0.22),
                  height: AppSizes.hp(0.09),

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),

                    image: DecorationImage(
                      image: AssetImage(item["image"]!),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                SizedBox(height: AppSizes.hp(0.01)),

                Text(
                  item["title"]!,
                  style: TextStyle(fontSize: AppSizes.wp(0.035)),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
