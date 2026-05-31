import 'package:get/get.dart';

class AppSizes {
  static double get width => Get.width;
  static double get height => Get.height;

  static double wp(double percent) {
    return width * percent;
  }

  static double hp(double percent) {
    return height * percent;
  }
}
