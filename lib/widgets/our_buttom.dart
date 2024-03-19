import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:velocity_x/velocity_x.dart';

Widget ourBouttom({onPress, color, textcolor, String? title}) {
  return InkWell(
    onTap: onPress,
    child: Container(
        width: Get.size.width - 20,
        height: 45,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),

          color: color, // هذا هو لون الحدود
        ),
        child: Center(child: title!.text.color(textcolor).bold.make())),
  );
}
