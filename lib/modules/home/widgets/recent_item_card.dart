import 'package:flutter/material.dart';

class RecentItemCard extends StatelessWidget {
  final String image;
  final String title;
  final String category;
  final String rating;
  final String ratingCount;

  const RecentItemCard({
    super.key,
    required this.image,
    required this.title,
    required this.category,
    required this.rating,
    required this.ratingCount,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      margin: EdgeInsets.only(bottom: screenHeight * 0.025),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          // 🔥 IMAGE
          ClipRRect(
            borderRadius: BorderRadius.circular(screenWidth * 0.04),

            child: Image.asset(
              image,

              width: screenWidth * 0.24,
              height: screenWidth * 0.24,

              fit: BoxFit.cover,
            ),
          ),

          SizedBox(width: screenWidth * 0.04),

          // 🔥 TEXTS
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                /// 🔥 TITLE
                Text(
                  title,

                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,

                  style: TextStyle(
                    fontSize: screenWidth * 0.045,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xff4A4B4D),
                  ),
                ),

                SizedBox(height: screenHeight * 0.008),

                /// 🔥 CATEGORY
                Text(
                  category,

                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,

                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: screenWidth * 0.036,
                  ),
                ),

                SizedBox(height: screenHeight * 0.01),

                /// 🔥 RATING
                Row(
                  children: [
                    Icon(
                      Icons.star,
                      color: const Color(0xFFFC6011),
                      size: screenWidth * 0.045,
                    ),

                    SizedBox(width: screenWidth * 0.01),

                    Text(
                      rating,

                      style: TextStyle(
                        color: const Color(0xFFFC6011),
                        fontWeight: FontWeight.bold,
                        fontSize: screenWidth * 0.038,
                      ),
                    ),

                    SizedBox(width: screenWidth * 0.015),

                    Expanded(
                      child: Text(
                        "($ratingCount Ratings)",

                        overflow: TextOverflow.ellipsis,

                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: screenWidth * 0.034,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
