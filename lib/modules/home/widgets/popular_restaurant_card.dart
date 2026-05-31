import 'package:flutter/material.dart';

class PopularRestaurantCard extends StatelessWidget {
  final String image;
  final String name;
  final String rating;
  final String type;

  const PopularRestaurantCard({
    super.key,
    required this.image,
    required this.name,
    required this.rating,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Padding(
      padding: EdgeInsets.only(bottom: width * 0.08),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),

            child: Image.asset(
              image,
              height: width * 0.5,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          SizedBox(height: width * 0.03),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.05),

            child: Text(
              name,

              style: TextStyle(
                fontSize: width * 0.045,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          SizedBox(height: width * 0.01),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.05),

            child: Row(
              children: [
                Icon(
                  Icons.star,
                  color: const Color(0xffFC6011),
                  size: width * 0.04,
                ),

                SizedBox(width: width * 0.01),

                Text(
                  rating,

                  style: TextStyle(
                    color: const Color(0xffFC6011),
                    fontSize: width * 0.03,
                  ),
                ),

                SizedBox(width: width * 0.02),

                Expanded(
                  child: Text(
                    type,

                    overflow: TextOverflow.ellipsis,

                    style: TextStyle(
                      color: const Color(0xffB6B7B7),
                      fontSize: width * 0.03,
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
}
