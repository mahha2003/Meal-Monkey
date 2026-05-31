import 'package:flutter/material.dart';
import 'package:flutter_application_2/core/constants/app_colors.dart';
import 'package:flutter_application_2/core/utils/app_sizes.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        SizedBox(height: AppSizes.hp(0.025)),

        Row(
          children: [
            Text(
              "Good morning ",
              style: TextStyle(
                color: AppColors.textDark,
                fontSize: AppSizes.wp(0.05),
              ),
            ),

            Text(
              "Maha 👋",
              style: TextStyle(
                color: AppColors.textDark,
                fontWeight: FontWeight.w600,
                fontSize: AppSizes.wp(0.055),
              ),
            ),
          ],
        ),

        SizedBox(height: AppSizes.hp(0.02)),

        Text(
          "Delivering to",
          style: TextStyle(
            color: AppColors.lightGrey,
            fontSize: AppSizes.wp(0.03),
          ),
        ),

        SizedBox(height: AppSizes.hp(0.006)),

        Row(
          children: [
            Text(
              "Current Location",
              style: TextStyle(
                color: AppColors.textGrey,
                fontWeight: FontWeight.bold,
                fontSize: AppSizes.wp(0.045),
              ),
            ),

            SizedBox(width: AppSizes.wp(0.01)),

            Icon(
              Icons.keyboard_arrow_down,
              color: AppColors.primary,
              size: AppSizes.wp(0.05),
            ),
          ],
        ),
      ],
    );
  }
}
