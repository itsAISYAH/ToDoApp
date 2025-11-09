import 'package:get/get.dart';
import 'package:flutter/material.dart';

extension PercentSized on double {
  double get hp => (Get.height * (this /100));
  double get wp => (Get.width * (this /100));
}

extension ResponsiveText on double {
  double get sp => Get.width / 100 * (this/3);
}

extension HexColor on Color {
  static Color fromHex(String hexColor) {
    final buffer = StringBuffer();
    if(hexColor.length == 6 || hexColor.length == 7) buffer.write
    ('ff');
    buffer.write(hexColor.replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }


String toHex({bool leadingHashSign = true}) => 
  '${leadingHashSign ? '#' : ''}'
  '${alpha.toRadixString(16).padLeft(2, '0')}'
  '${red.toRadixString(16).padLeft(2, '0')}'
  '${green.toRadixString(16).padLeft(2, '0')}'
  '${blue.toRadixString(16).padLeft(2, '0')}';
}
