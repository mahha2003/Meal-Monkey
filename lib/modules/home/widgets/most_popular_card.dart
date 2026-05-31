import 'package:flutter/material.dart';

class MostPopularCard extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;
  final String rating;

  const MostPopularCard({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      width: size.width * 0.65,

      margin: EdgeInsets.only(right: size.width * 0.04),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          // 🔥 IMAGE
          ClipRRect(
            borderRadius: BorderRadius.circular(20),

            child: Image.asset(
              image,
              height: size.height * 0.22,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          SizedBox(height: size.height * 0.012),

          // 🔥 TITLE
          Text(
            title,

            maxLines: 1,
            overflow: TextOverflow.ellipsis,

            style: TextStyle(
              fontSize: size.width * 0.045,
              fontWeight: FontWeight.bold,
              color: const Color(0xff4A4B4D),
            ),
          ),

          SizedBox(height: size.height * 0.006),

          // 🔥 RATING + SUBTITLE
          Row(
            children: [
              Icon(Icons.star, color: Colors.orange, size: size.width * 0.045),

              SizedBox(width: size.width * 0.01),

              Text(
                rating,

                style: TextStyle(
                  color: Colors.orange,
                  fontWeight: FontWeight.bold,
                  fontSize: size.width * 0.035,
                ),
              ),

              SizedBox(width: size.width * 0.02),

              Expanded(
                child: Text(
                  subtitle,

                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,

                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: size.width * 0.032,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
