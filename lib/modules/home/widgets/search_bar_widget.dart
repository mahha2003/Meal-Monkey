import 'package:flutter/material.dart';
import 'package:flutter_application_2/core/utils/app_sizes.dart';

class SearchBarWidget extends StatelessWidget {
  final String hint;

  const SearchBarWidget({super.key, this.hint = "Search food"});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppSizes.wp(0.04)),

      height: AppSizes.hp(0.065),

      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(30),
      ),

      child: Row(
        children: [
          Icon(
            Icons.search,
            color: const Color(0xff7C7D7E),
            size: AppSizes.wp(0.07),
          ),

          SizedBox(width: AppSizes.wp(0.03)),

          Text(
            hint,
            style: TextStyle(color: Colors.grey, fontSize: AppSizes.wp(0.035)),
          ),
        ],
      ),
    );
  }
}
